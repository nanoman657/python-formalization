import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22bv
import PyLean.Bytecode.Wave22bw
import PyLean.Bytecode.Wave22bx
import PyLean.Bytecode.Wave22by
import PyLean.Bytecode.Wave22c

/-!
PyLean.Tier2.LibBridgesExt180 — Auto-generated ConcreteBridgeExt2 Shards (Shard 180, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt180

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_SimpleXMLRPCRequestHandler_decode_request_content_L537_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "headers" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "content-encoding", .str "identity"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (call6) "lower" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call11) (.str "identity") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (arg1) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt7 rt12 arg0 a2 m4 call6 m9 call11 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12 hp_13 hcm_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_SimpleXMLRPCRequestHandler_decode_request_content_L537_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt12 rt13 arg0 a2 m4 .null call6 m9 .null call11 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_5 : Val) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_XMLRPCDocGenerator_generate_html_documentation_L847_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (1 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt5) (arg0) "system_listMethods" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 rt5 k_5 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgme_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_XMLRPCDocGenerator_generate_html_documentation_L847_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_5 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt17 : Rt) (rt23 : Rt) (rt26 : Rt) (rt29 : Rt) (rt31 : Rt) (rt35 : Rt) (rt40 : Rt) (rt46 : Rt) (rt48 : Rt) (rt50 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (sm5 : Val) (sself6 : Val) (sm8 : Val) (sself9 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (g20 : Val) (arg1 : Val) (call22 : Val) (sm24 : Val) (sself25 : Val) (sm27 : Val) (sself28 : Val) (call30 : Val) (g32 : Val) (arg2 : Val) (call34 : Val) (m37 : Val) (call39 : Val) (g41 : Val) (a44 : Val) (call45 : Val) (call47 : Val) (call49 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py__copy_archive_L53_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_maybe_open" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "rb"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call3) (specialName 1) (rt4) (rt7) (some (sm5, sself6))) →
    (ConcreteExtLookupSpecial ext (call3) (specialName 0) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt12) (call11) "read" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [Val.int 2])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (call16) (.bytes [35, 33]) (.bool false)) →
    (ConcreteGlobalRead (rt17) f "_maybe_open" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [arg1, .str "wb"])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call22) (specialName 1) (rt23) (rt26) (some (sm24, sself25))) →
    (ConcreteExtLookupSpecial ext (call22) (specialName 0) (rt26) (rt29) (some (sm27, sself28))) →
    (ConcreteExtCall2 ext (sm27) ((withSelf (sself28) [])) ([]) (rt29) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt31) f "_write_file_prefix" (g32)) →
    (ConcreteExtCall2 ext (g32) ((withSelf (.null) [call30, arg2])) ([]) (rt31) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteMethodRead (rt35) (call30) "write" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [call16])) ([]) (rt35) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteGlobalRead (rt40) f "shutil" (g41)) →
    (ConcreteAttrRead2 (rt40) (g41) "copyfileobj" (a44)) →
    (ConcreteExtCall2 ext (a44) ((withSelf (.null) [call11, call30])) ([]) (rt40) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm24) ((withSelf (sself25) [.none, .none, .none])) ([]) (rt46) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm5) ((withSelf (sself6) [.none, .none, .none])) ([]) (rt48) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteTruthy (rt50) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 63) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt4 rt7 rt10 rt12 rt17 rt23 rt26 rt29 rt31 rt35 rt40 rt46 rt48 rt50 g1 arg0 call3 sm5 sself6 sm8 sself9 call11 m14 call16 g20 arg1 call22 sm24 sself25 sm27 sself28 call30 g32 arg2 call34 m37 call39 g41 a44 call45 call47 call49 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hls_8 hls_9 hcall_1 hp_13 hp_14 hgm_15 hcall_2 hp_19 hp_20 hcm_21 hlg_22 hcall_3 hp_26 hls_27 hls_28 hcall_4 hp_32 hp_33 hlg_34 hcall_5 hp_38 hgm_39 hcall_6 hp_43 hlg_44 hga_45 hcall_7 hp_49 hcall_8 hp_53 hcall_9 hp_57 htr_58
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt13 := rt12
  let rt18 := rt17
  let rt21 := rt18
  let rt33 := rt31
  let rt36 := rt35
  let rt42 := rt40
  let rt43 := rt42
  let rt52 := rt50
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py__copy_archive_L53_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt7 rt10 rt12 rt13 rt17 rt18 rt21 rt23 rt26 rt29 rt31 rt33 rt35 rt36 rt40 rt42 rt43 rt46 rt48 rt50 rt52 g1 arg0 call3 sm5 sself6 sm8 sself9 call11 m14 .null call16 g20 arg1 call22 sm24 sself25 sm27 sself28 call30 g32 arg2 call34 m37 .null call39 g41 a44 call45 call47 call49
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_27) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_49 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_53 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_57 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_58)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt18 : Rt) (k_8 : Val) (k_10 : Val) (k_12 : Val) (k_20 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g7 : Val) (call9 : Val) (g15 : Val) (arg1 : Val) (arg2 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py_create_archive_L76_code k_8 k_10 k_12 k_20)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "read"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteGlobalRead (rt4) f "hasattr" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, .str "readline"])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt10) (.bool true) true) →
    (ConcreteGlobalRead (rt10) f "_copy_archive" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 rt10 rt18 k_8 k_10 k_12 k_20 g1 arg0 call3 g7 call9 g15 arg1 arg2 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hcall_1 hp_14 htr_15 hp_16 htr_17 hlg_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py_create_archive_L76_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 k_8 k_10 k_12 k_20 g1 arg0 call3 g7 call9 g15 arg1 arg2 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt17 : Rt) (rt21 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (sm5 : Val) (sself6 : Val) (sm8 : Val) (sself9 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py_get_interpreter_L175_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_maybe_open" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "rb"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call3) (specialName 1) (rt4) (rt7) (some (sm5, sself6))) →
    (ConcreteExtLookupSpecial ext (call3) (specialName 0) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt12) (call11) "read" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [Val.int 2])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteCompare 88 (call16) (.bytes [35, 33]) (.bool false)) →
    (ConcreteExtCall2 ext (sm5) ((withSelf (sself6) [.none, .none, .none])) ([]) (rt17) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt4 rt7 rt10 rt12 rt17 rt21 g1 arg0 call3 sm5 sself6 sm8 sself9 call11 m14 call16 call20 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hls_6 hls_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17 hcm_18 hcall_3 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt13 := rt12
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py_get_interpreter_L175_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt7 rt10 rt12 rt13 rt17 rt18 rt21 g1 arg0 call3 sm5 sself6 sm8 sself9 call11 m14 .null call16 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_22

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt13 : Rt) (rt19 : Rt) (rt25 : Rt) (rt31 : Rt) (rt37 : Rt) (rt43 : Rt) (rt48 : Rt) (rt63 : Rt) (rt80 : Rt) (k_4 : Val) (k_15 : Val) (k_18 : Val) (k_21 : Val) (k_27 : Val) (mod1 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (callkw12 : Val) (m15 : Val) (callkw18 : Val) (m21 : Val) (callkw24 : Val) (m27 : Val) (callkw30 : Val) (m33 : Val) (callkw36 : Val) (m39 : Val) (callkw42 : Val) (m45 : Val) (arg0 : Val) (call47 : Val) (a50 : Val) (g53 : Val) (a56 : Val) (m58 : Val) (a61 : Val) (call62 : Val) (g66 : Val) (a69 : Val) (a71 : Val) (a73 : Val) (a75 : Val) (a77 : Val) (callkw79 : Val) (kw11 : List String) (kw17 : List String) (kw23 : List String) (kw29 : List String) (kw35 : List String) (kw41 : List String) (kw78 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py_main_L181_code k_4 k_15 k_18 k_21 k_27)) →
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
    (kwNames (k_4) (rt7) = .ok kw11 (rt7)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "--output", .str "-o", .none, .str "The name of the output archive. Required if `SOURCE` is an archive."])) (kw11) (rt7) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (call6) "add_argument" (m15)) →
    (kwNames (k_4) (rt13) = .ok kw17 (rt13)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "--python", .str "-p", .none, .str "The name of the Python interpreter to use (default: no shebang line)."])) (kw17) (rt13) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call6) "add_argument" (m21)) →
    (kwNames (k_4) (rt19) = .ok kw23 (rt19)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str "--main", .str "-m", .none, .str "The main function of the application (default: use an existing `__main__.py`)."])) (kw23) (rt19) (rt25) (callkw24)) →
    (rt25.pendingExc = .null) →
    (ConcreteMethodRead (rt25) (call6) "add_argument" (m27)) →
    (kwNames (k_15) (rt25) = .ok kw29 (rt25)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [.str "--compress", .str "-c", .str "store_true", .str "Compress files with the deflate method. Files are stored uncompressed by default."])) (kw29) (rt25) (rt31) (callkw30)) →
    (rt31.pendingExc = .null) →
    (ConcreteMethodRead (rt31) (call6) "add_argument" (m33)) →
    (kwNames (k_18) (rt31) = .ok kw35 (rt31)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [.str "--info", .bool false, .str "store_true", .str "Display the interpreter from the archive."])) (kw35) (rt31) (rt37) (callkw36)) →
    (rt37.pendingExc = .null) →
    (ConcreteMethodRead (rt37) (call6) "add_argument" (m39)) →
    (kwNames (k_21) (rt37) = .ok kw41 (rt37)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [.str "source", .str "Source directory (or existing archive)."])) (kw41) (rt37) (rt43) (callkw42)) →
    (rt43.pendingExc = .null) →
    (ConcreteMethodRead (rt43) (call6) "parse_args" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [arg0])) ([]) (rt43) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteAttrRead2 (rt48) (call47) "info" (a50)) →
    (ConcreteTruthy (rt48) (a50) false) →
    (ConcreteGlobalRead (rt48) f "os" (g53)) →
    (ConcreteAttrRead2 (rt48) (g53) "path" (a56)) →
    (ConcreteMethodRead (rt48) (a56) "isfile" (m58)) →
    (ConcreteAttrRead2 (rt48) (call47) "source" (a61)) →
    (ConcreteExtCall2 ext (m58) ((withSelf (.null) [a61])) ([]) (rt48) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteTruthy (rt63) (call62) false) →
    (ConcreteGlobalRead (rt63) f "create_archive" (g66)) →
    (ConcreteAttrRead2 (rt63) (call47) "source" (a69)) →
    (ConcreteAttrRead2 (rt63) (call47) "output" (a71)) →
    (ConcreteAttrRead2 (rt63) (call47) "python" (a73)) →
    (ConcreteAttrRead2 (rt63) (call47) "main" (a75)) →
    (ConcreteAttrRead2 (rt63) (call47) "compress" (a77)) →
    (kwNames (k_27) (rt63) = .ok kw78 (rt63)) →
    (ConcreteExtCall2 ext (g66) ((withSelf (.null) [a69, a71, a73, a75, a77])) (kw78) (rt63) (rt80) (callkw79)) →
    (rt80.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 95) f none rt = .ok (.none) { rt80 with pyRecursionRemaining := (rt80).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt2 rt7 rt13 rt19 rt25 rt31 rt37 rt43 rt48 rt63 rt80 k_4 k_15 k_18 k_21 k_27 mod1 m4 call6 m9 callkw12 m15 callkw18 m21 callkw24 m27 callkw30 m33 callkw36 m39 callkw42 m45 arg0 call47 a50 g53 a56 m58 a61 call62 g66 a69 a71 a73 a75 a77 callkw79 kw11 kw17 kw23 kw29 kw35 kw41 kw78 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hp_10 hcall_1 hp_14 hgm_15 hp_16 hcall_2 hp_20 hgm_21 hp_22 hcall_3 hp_26 hgm_27 hp_28 hcall_4 hp_32 hgm_33 hp_34 hcall_5 hp_38 hgm_39 hp_40 hcall_6 hp_44 hgm_45 hcall_7 hp_49 hp_50 hga_51 htr_52 hlg_53 hga_54 hgm_55 hga_56 hcall_8 hp_60 htr_61 hlg_62 hga_63 hga_64 hga_65 hga_66 hga_67 hp_68 hcall_9 hp_72
  let rt3 := rt2
  let rt8 := rt7
  let rt14 := rt13
  let rt20 := rt19
  let rt26 := rt25
  let rt32 := rt31
  let rt38 := rt37
  let rt44 := rt43
  let rt49 := rt48
  let rt52 := rt49
  let rt54 := rt52
  let rt55 := rt54
  let rt57 := rt55
  let rt60 := rt57
  let rt65 := rt63
  let rt67 := rt65
  let rt68 := rt67
  let rt70 := rt68
  let rt72 := rt70
  let rt74 := rt72
  let rt76 := rt74
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipapp_py_main_L181_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt13 rt14 rt19 rt20 rt25 rt26 rt31 rt32 rt37 rt38 rt43 rt44 rt48 rt49 rt52 rt54 rt55 rt57 rt60 rt63 rt65 rt67 rt68 rt70 rt72 rt74 rt76 rt80 k_4 k_15 k_18 k_21 k_27 mod1 m4 .null call6 m9 .null callkw12 m15 .null callkw18 m21 .null callkw24 m27 .null callkw30 m33 .null callkw36 m39 .null callkw42 m45 .null arg0 call47 a50 g53 a56 m58 .null a61 call62 g66 a69 a71 a73 a75 a77 callkw79 kw11 kw17 kw23 kw29 kw35 kw41 kw78
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) hp_34 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_49 hp_50 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_52) (concrete_loadGlobal_of_read _ _ _ _ hlg_53) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_54) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_55) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_56) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_60 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_61) (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_66) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_67) hp_68 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_72

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile__read2_L1223_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_compress_left" (a2)) →
    (ConcreteCompare 58 (a2) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.bytes []) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile__read2_L1223_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (arg1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a8 : Val) (res9 : Val) (a14 : Val) (a16 : Val) (a18 : Val) (res19 : Val) (sl21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_peek_L1071_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_readbuffer" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "_offset" (a8)) →
    (ConcreteBinOp2 (rt6) 10 (call5) (a8) (res9)) →
    (ConcreteCompare 148 (arg1) (res9) (.bool false)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_readbuffer" (a14)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_offset" (a16)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_offset" (a18)) →
    (ConcreteBinOp2 (rt6) 0 (a18) (.int (512)) (res19)) →
    (ConcreteGetItem ({ rt6 with heap := (rt6).heap.push (.slice (a16) (res19) .none) }) (a14) (.ref (rt6).heap.size) (sl21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (sl21) { { rt6 with heap := (rt6).heap.push (.slice (a16) (res19) .none) } with pyRecursionRemaining := ({ rt6 with heap := (rt6).heap.push (.slice (a16) (res19) .none) }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt6 arg1 g1 arg0 a4 call5 a8 res9 a14 a16 a18 res19 sl21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hga_8 hbo_9 hcm_10 hga_11 hga_12 hga_13 hbo_14 hgi_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt20 := rt17
  let rt22 := { rt20 with heap := (rt20).heap.push (.slice (a16) (res19) .none) }
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_peek_L1071_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt15 rt17 rt20 rt22 arg1 g1 arg0 a4 call5 a8 res9 a14 a16 a18 res19 sl21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_15)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (sl5 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_read1_L1134_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_readbuffer" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_offset" (a4)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a4) (.none) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a4) (.none) .none) }) (rt7) (arg0) "_readbuffer" (.bytes [])) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_offset" (Val.int 0)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_eof" (a10)) →
    (ConcreteTruthy (rt8) (a10) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 23) f none rt = .ok (sl5) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt7 rt8 arg1 arg0 a2 a4 sl5 a10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hga_4 hgi_5 hp_6 hsa_7 hsa_8 hga_9 htr_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := { rt3 with heap := (rt3).heap.push (.slice (a4) (.none) .none) }
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_read1_L1134_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt8 rt9 rt12 arg1 arg0 a2 a4 sl5 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_5) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_10)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt11 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a6 : Val) (a8 : Val) (sl9 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_read_L1089_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ((arg1 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_readbuffer" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_offset" (a8)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a8) (.none) .none) }) (a6) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl9)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a8) (.none) .none) }) (rt11) (arg0) "_readbuffer" (.bytes [])) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_offset" (Val.int 0)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_eof" (a14)) →
    (ConcreteTruthy (rt12) (a14) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 27) f none rt = .ok (sl9) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt11 rt12 arg0 a2 arg1 a6 a8 sl9 a14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hp_4 hga_5 hga_6 hgi_7 hp_8 hsa_9 hsa_10 hga_11 htr_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := { rt7 with heap := (rt7).heap.push (.slice (a8) (.none) .none) }
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_read_L1089_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt10 rt11 rt12 rt13 rt16 arg0 a2 arg1 a6 a8 sl9 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_7) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_12)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg1 : Val) (g3 : Val) (a6 : Val) (m8 : Val) (arg0 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_readline_L1055_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "BufferedIOBase" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "readline" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt11 arg1 g3 a6 m8 arg0 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_readline_L1055_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 arg1 g3 a6 m8 .null arg0 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt48 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m10 : Val) (call12 : Val) (arg2 : Val) (g14 : Val) (a17 : Val) (arg1 : Val) (a21 : Val) (res26 : Val) (a29 : Val) (res30 : Val) (a35 : Val) (g36 : Val) (m45 : Val) (call47 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_seek_L1251_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_seekable" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tell" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "os" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "SEEK_SET" (a17)) →
    (ConcreteCompare 88 (arg2) (a17) (.bool true)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt13) (arg0) "_orig_file_size" (a21)) →
    (ConcreteCompare 148 (arg1) (a21) (.bool false)) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteBinOp2 (rt13) 10 (arg1) (call12) (res26)) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt13) (arg0) "_offset" (a29)) →
    (ConcreteBinOp2 (rt13) 0 (res26) (a29) (res30)) →
    (6 < f.fast.size) →
    (ConcreteCompare 188 (res30) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 (rt13) (arg0) "_compress_type" (a35)) →
    (ConcreteGlobalRead (rt13) f "ZIP_STORED" (g36)) →
    (ConcreteCompare 88 (a35) (g36) (.bool false)) →
    (ConcreteCompare 18 (res26) (Val.int 0) (.bool false)) →
    (ConcreteCompare 148 (res26) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt13) (arg0) "tell" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [])) ([]) (rt13) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (call47) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt13 rt48 arg0 a2 a6 m10 call12 arg2 g14 a17 arg1 a21 res26 a29 res30 a35 g36 m45 call47 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hga_5 htr_6 hgm_7 hcall_0 hp_11 hp_12 hlg_13 hga_14 hcm_15 hp_16 hga_17 hcm_18 hcm_19 hbo_20 hp_21 hga_22 hbo_23 hp_24 hcm_25 hga_26 hlg_27 hcm_28 hcm_29 hcm_30 hgm_31 hcall_1 hp_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  let rt27 := rt24
  let rt28 := rt27
  let rt31 := rt28
  let rt32 := rt31
  let rt34 := rt32
  let rt37 := rt34
  let rt38 := rt37
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipExtFile_seek_L1251_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt13 rt15 rt16 rt18 rt20 rt22 rt24 rt27 rt28 rt31 rt32 rt34 rt37 rt38 rt40 rt42 rt44 rt48 arg0 a2 a6 m10 .null call12 arg2 g14 a17 arg1 a21 res26 a29 res30 a35 g36 m45 .null call47
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_35

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (rt21 : Rt) (rt33 : Rt) (rt41 : Rt) (rt44 : Rt) (rt45 : Rt) (rt49 : Rt) (rt50 : Rt) (rt51 : Rt) (rt57 : Rt) (rt58 : Rt) (rt59 : Rt) (rt60 : Rt) (rt67 : Rt) (k_16 : Val) (k_17 : Val) (arg2 : Val) (g3 : Val) (arg3 : Val) (call5 : Val) (arg4 : Val) (arg0 : Val) (mp10 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (a23 : Val) (g26 : Val) (arg1 : Val) (g28 : Val) (a31 : Val) (call32 : Val) (g36 : Val) (g38 : Val) (call40 : Val) (g46 : Val) (call48 : Val) (g52 : Val) (a55 : Val) (call56 : Val) (m64 : Val) (call66 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile___init___L1448_code k_16 k_17)) →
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
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_16) (arg2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_check_compression" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_allowZip64" (arg4)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_didModify" (.bool false)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "debug" (Val.int 0)) →
    (mkDict (rt9) = .ok mp10 rt11) →
    (ConcreteAttrWrite (rt11) (rt13) (arg0) "NameToInfo" (mp10)) →
    (ConcreteAttrWrite ({ rt13 with heap := (rt13).heap.push (.list ([] : List Val).toArray) }) (rt14) (arg0) "filelist" (.ref (rt13).heap.size)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "compression" (arg3)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "compresslevel" (arg5)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "mode" (arg2)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "pwd" (.none)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_comment" (.bytes [])) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "_strict_timestamps" (arg6)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "metadata_encoding" (arg7)) →
    (ConcreteAttrRead2 (rt21) (arg0) "metadata_encoding" (a23)) →
    (ConcreteTruthy (rt21) (a23) false) →
    (ConcreteGlobalRead (rt21) f "isinstance" (g26)) →
    (ConcreteGlobalRead (rt21) f "os" (g28)) →
    (ConcreteAttrRead2 (rt21) (g28) "PathLike" (a31)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [arg1, a31])) ([]) (rt21) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteTruthy (rt33) (call32) false) →
    (ConcreteGlobalRead (rt33) f "isinstance" (g36)) →
    (ConcreteGlobalRead (rt33) f "str" (g38)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [arg1, g38])) ([]) (rt33) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteTruthy (rt41) (call40) false) →
    (ConcreteAttrWrite (rt41) (rt44) (arg0) "_filePassed" (Val.int 1)) →
    (ConcreteAttrWrite (rt44) (rt45) (arg0) "fp" (arg1)) →
    (ConcreteGlobalRead (rt45) f "getattr" (g46)) →
    (ConcreteExtCall2 ext (g46) ((withSelf (.null) [arg1, .str "name", .none])) ([]) (rt45) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "filename" (call48)) →
    (ConcreteAttrWrite (rt50) (rt51) (arg0) "_fileRefCnt" (Val.int 1)) →
    (ConcreteGlobalRead (rt51) f "threading" (g52)) →
    (ConcreteAttrRead2 (rt51) (g52) "RLock" (a55)) →
    (ConcreteExtCall2 ext (a55) ((withSelf (.null) [])) ([]) (rt51) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteAttrWrite (rt57) (rt58) (arg0) "_lock" (call56)) →
    (ConcreteAttrWrite (rt58) (rt59) (arg0) "_seekable" (.bool true)) →
    (ConcreteAttrWrite (rt59) (rt60) (arg0) "_writing" (.bool false)) →
    (ConcreteCompare 88 (arg2) (.str "r") (.bool true)) →
    (ConcreteMethodRead (rt60) (arg0) "_RealGetContents" (m64)) →
    (ConcreteExtCall2 ext (m64) ((withSelf (.null) [])) ([]) (rt60) (rt67) (call66)) →
    (rt67.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 95) f none rt = .ok (.none) { rt67 with pyRecursionRemaining := (rt67).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 rt7 rt8 rt9 rt11 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt33 rt41 rt44 rt45 rt49 rt50 rt51 rt57 rt58 rt59 rt60 rt67 k_16 k_17 arg2 g3 arg3 call5 arg4 arg0 mp10 arg5 arg6 arg7 a23 g26 arg1 g28 a31 call32 g36 g38 call40 g46 call48 g52 a55 call56 m64 call66 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hct_8 hlg_9 hcall_0 hp_13 hsa_14 hsa_15 hsa_16 hp_17 hsa_19 hsa_20 hsa_21 hsa_22 hsa_23 hsa_24 hsa_25 hsa_26 hsa_27 hga_28 htr_29 hlg_30 hlg_31 hga_32 hcall_1 hp_36 htr_37 hlg_38 hlg_39 hcall_2 hp_43 htr_44 hsa_45 hsa_46 hlg_47 hcall_3 hp_51 hsa_52 hsa_53 hlg_54 hga_55 hcall_4 hp_59 hsa_60 hsa_61 hsa_62 hcm_63 hgm_64 hcall_5 hp_68
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt12 := rt11
  let rt22 := rt21
  let rt25 := rt22
  let rt27 := rt25
  let rt29 := rt27
  let rt30 := rt29
  let rt35 := rt33
  let rt37 := rt35
  let rt39 := rt37
  let rt43 := rt41
  let rt47 := rt45
  let rt53 := rt51
  let rt54 := rt53
  let rt61 := rt60
  let rt63 := rt61
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile___init___L1448_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt8 rt9 rt11 rt12 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt25 rt27 rt29 rt30 rt33 rt35 rt37 rt39 rt41 rt43 rt44 rt45 rt47 rt49 rt50 rt51 rt53 rt54 rt57 rt58 rt59 rt60 rt61 rt63 rt67 k_16 k_17 arg2 g3 arg3 call5 arg4 arg0 mp10 arg5 arg6 arg7 a23 g26 arg1 g28 a31 call32 g36 g38 call40 g46 call48 g52 a55 call56 m64 .null call66
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) hp_17 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_43 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_44) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_51 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_52) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_53) (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_55) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_59 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_60) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_61) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_62) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_63) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_64) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_68

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt11 : Rt) (rt42 : Rt) (rt43 : Rt) (rt48 : Rt) (rt49 : Rt) (rt59 : Rt) (rt61 : Rt) (rt62 : Rt) (rt66 : Rt) (arg2 : Val) (arg0 : Val) (a4 : Val) (arg1 : Val) (g9 : Val) (a13 : Val) (g14 : Val) (a19 : Val) (a23 : Val) (a29 : Val) (a33 : Val) (a37 : Val) (m39 : Val) (call41 : Val) (m45 : Val) (call47 : Val) (a51 : Val) (m53 : Val) (m56 : Val) (call58 : Val) (call60 : Val) (g63 : Val) (call65 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile__open_to_write_L1829_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_writing" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg1) "compress_size" (Val.int 0)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg1) "CRC" (Val.int 0)) →
    (ConcreteGlobalRead (rt8) f "_MASK_UTF_FILENAME" (g9)) →
    (ConcreteAttrWrite (rt8) (rt11) (arg1) "flag_bits" (g9)) →
    (ConcreteAttrRead2 (rt11) (arg1) "compress_type" (a13)) →
    (ConcreteGlobalRead (rt11) f "ZIP_LZMA" (g14)) →
    (ConcreteCompare 88 (a13) (g14) (.bool false)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_seekable" (a19)) →
    (ConcreteTruthy (rt11) (a19) true) →
    (ConcreteAttrRead2 (rt11) (arg1) "external_attr" (a23)) →
    (ConcreteTruthy (rt11) (a23) true) →
    (ConcreteTruthy (rt11) (arg2) true) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_allowZip64" (a29)) →
    (ConcreteTruthy (rt11) (a29) true) →
    (ConcreteAttrRead2 (rt11) (arg0) "_seekable" (a33)) →
    (ConcreteTruthy (rt11) (a33) false) →
    (ConcreteAttrRead2 (rt11) (arg0) "fp" (a37)) →
    (ConcreteMethodRead (rt11) (a37) "tell" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [])) ([]) (rt11) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteAttrWrite (rt42) (rt43) (arg1) "header_offset" (call41)) →
    (ConcreteMethodRead (rt43) (arg0) "_writecheck" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [arg1])) ([]) (rt43) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteAttrWrite (rt48) (rt49) (arg0) "_didModify" (.bool true)) →
    (ConcreteAttrRead2 (rt49) (arg0) "fp" (a51)) →
    (ConcreteMethodRead (rt49) (a51) "write" (m53)) →
    (ConcreteMethodRead (rt49) (arg1) "FileHeader" (m56)) →
    (ConcreteExtCall2 ext (m56) ((withSelf (.null) [arg2])) ([]) (rt49) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [call58])) ([]) (rt59) (rt61) (call60)) →
    (rt61.pendingExc = .null) →
    (ConcreteAttrWrite (rt61) (rt62) (arg0) "_writing" (.bool true)) →
    (ConcreteGlobalRead (rt62) f "_ZipWriteFile" (g63)) →
    (ConcreteExtCall2 ext (g63) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt62) (rt66) (call65)) →
    (rt66.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 75) f none rt = .ok (call65) { rt66 with pyRecursionRemaining := (rt66).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt7 rt8 rt11 rt42 rt43 rt48 rt49 rt59 rt61 rt62 rt66 arg2 arg0 a4 arg1 g9 a13 g14 a19 a23 a29 a33 a37 m39 call41 m45 call47 a51 m53 m56 call58 call60 g63 call65 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hga_4 htr_5 hsa_6 hsa_7 hlg_8 hsa_9 hga_10 hlg_11 hcm_12 hga_13 htr_14 hga_15 htr_16 htr_17 hp_18 hga_19 htr_20 hga_21 htr_22 hga_23 hgm_24 hcall_0 hp_28 hsa_29 hgm_30 hcall_1 hp_34 hsa_35 hga_36 hgm_37 hgm_38 hcall_2 hp_42 hcall_3 hp_46 hsa_47 hlg_48 hcall_4 hp_52
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt8
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt18
  let rt22 := rt21
  let rt25 := rt22
  let rt27 := rt25
  let rt28 := rt27
  let rt31 := rt28
  let rt32 := rt31
  let rt35 := rt32
  let rt36 := rt35
  let rt38 := rt36
  let rt44 := rt43
  let rt50 := rt49
  let rt52 := rt50
  let rt55 := rt52
  let rt64 := rt62
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile__open_to_write_L1829_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt8 rt10 rt11 rt12 rt15 rt16 rt18 rt21 rt22 rt25 rt27 rt28 rt31 rt32 rt35 rt36 rt38 rt42 rt43 rt44 rt48 rt49 rt50 rt52 rt55 rt59 rt61 rt62 rt64 rt66 arg2 arg0 a4 arg1 g9 a13 g14 a19 a23 a29 a33 a37 m39 .null call41 m45 .null call47 a51 m53 .null m56 .null call58 call60 g63 call65
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_28 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_34 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_42 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_46 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_52

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt16 : Rt) (rt18 : Rt) (rt23 : Rt) (rt25 : Rt) (rt27 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (m6 : Val) (call8 : Val) (fn10 : Val) (m13 : Val) (arg2 : Val) (call15 : Val) (call17 : Val) (m20 : Val) (fn22 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile__sanitize_windows_name_L1904_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_windows_illegal_name_trans_table" (a2)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "translate" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt9) = .ok fn10 rt11) →
    (ConcreteMethodRead (rt11) (call8) "split" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg2])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn10) ((withSelf (call15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt18) (arg2) "join" (m20)) →
    ((makeFuncBody P f.globals f.builtins (k_4) : RM Val) (rt18) = .ok fn22 rt23) →
    (ConcreteExtCall2 ext (fn22) ((withSelf (call17) [])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt9 rt11 rt16 rt18 rt23 rt25 rt27 k_3 k_4 arg0 a2 arg1 m6 call8 fn10 m13 arg2 call15 call17 m20 fn22 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 htr_5 hgm_6 hcall_0 hp_10 hp_11 hp_12 hgm_13 hcall_1 hp_17 hcall_2 hp_21 hp_22 hgm_23 hp_24 hcall_3 hp_28 hcall_4 hp_32 hp_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt12 := rt11
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile__sanitize_windows_name_L1904_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt11 rt12 rt16 rt18 rt19 rt23 rt25 rt27 k_3 k_4 arg0 a2 arg1 m6 .null call8 fn10 m13 .null arg2 call15 call17 m20 .null fn22 call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) hp_24 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 hp_33

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt17 : Rt) (rt18 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile_comment_L1700_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "ZIP_MAX_COMMENT" (g13)) →
    (ConcreteCompare 148 (call11) (g13) (.bool false)) →
    (ConcreteAttrWrite (rt12) (rt17) (arg0) "_comment" (arg1)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_didModify" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt6 rt12 rt17 rt18 k_2 g1 arg1 g3 call5 g9 call11 g13 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hcall_1 hp_13 hlg_14 hcm_15 hsa_16 hsa_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile_comment_L1700_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt18 k_2 g1 arg1 g3 call5 g9 call11 g13 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (rt17 : Rt) (rt23 : Rt) (rt29 : Rt) (k_5 : Val) (k_7 : Val) (k_10 : Val) (k_20 : Val) (k_24 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (dv6 : Val) (a9 : Val) (g12 : Val) (arg1 : Val) (g14 : Val) (call16 : Val) (dv22 : Val) (m25 : Val) (arg4 : Val) (callkw28 : Val) (kw27 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile_open_L1718_code k_5 k_7 k_10 k_20 k_24)) →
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
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (ConcreteContains (rt1) (k_24) (arg2) true) →
    (ConcreteTruthy (rt1) (arg3) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt7) (dv6) "fp" (a9)) →
    (ConcreteTruthy (rt7) (a9) true) →
    (ConcreteGlobalRead (rt7) f "isinstance" (g12)) →
    (ConcreteGlobalRead (rt7) f "ZipInfo" (g14)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg1, g14])) ([]) (rt7) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    (5 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (.str "w") (.bool true)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt17) = .ok dv22 rt23) →
    ((dv22 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt23) (dv22) "_open_to_write" (m25)) →
    (kwNames (k_5) (rt23) = .ok kw27 (rt23)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [arg1, arg4])) (kw27) (rt23) (rt29) (callkw28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (callkw28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt1 rt7 rt17 rt23 rt29 k_5 k_7 k_10 k_20 k_24 arg0 arg2 arg3 dv6 a9 g12 arg1 g14 call16 dv22 m25 arg4 callkw28 kw27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hct_7 htr_8 hp_9 hp_10 hga_11 htr_12 hlg_13 hlg_14 hcall_0 hp_18 htr_19 hp_20 hcm_21 hp_22 hp_23 hgm_24 hp_25 hcall_1 hp_29
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  let rt20 := rt19
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipFile_open_L1718_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt8 rt11 rt13 rt15 rt17 rt19 rt20 rt23 rt24 rt29 k_5 k_7 k_10 k_20 k_24 arg0 arg2 arg3 dv6 a9 g12 arg1 g14 call16 dv22 m25 .null arg4 callkw28 kw27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) hp_25 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo_FileHeader_L518_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "date_time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo_FileHeader_L518_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt24 : Rt) (rt27 : Rt) (rt30 : Rt) (rt31 : Rt) (rt32 : Rt) (rt33 : Rt) (rt34 : Rt) (rt35 : Rt) (rt36 : Rt) (rt37 : Rt) (rt38 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (call4 : Val) (arg2 : Val) (res8 : Val) (g12 : Val) (g18 : Val) (a21 : Val) (g25 : Val) (g28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo___init___L450_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "orig_filename" (arg1)) →
    (ConcreteGlobalRead (rt1) f "_sanitize_filename" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "filename" (call4)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "date_time" (arg2)) →
    (ConcreteBinOp2 (rt7) 26 (arg2) (Val.int 0) (res8)) →
    (ConcreteCompare 18 (res8) (.int (1980)) (.bool false)) →
    (ConcreteGlobalRead (rt7) f "ZIP_STORED" (g12)) →
    (ConcreteAttrWrite (rt7) (rt14) (arg0) "compress_type" (g12)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "compress_level" (.none)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "comment" (.bytes [])) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "extra" (.bytes [])) →
    (ConcreteGlobalRead (rt17) f "sys" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "platform" (a21)) →
    (ConcreteCompare 88 (a21) (.str "win32") (.bool false)) →
    (ConcreteAttrWrite (rt17) (rt24) (arg0) "create_system" (Val.int 3)) →
    (ConcreteGlobalRead (rt24) f "DEFAULT_VERSION" (g25)) →
    (ConcreteAttrWrite (rt24) (rt27) (arg0) "create_version" (g25)) →
    (ConcreteGlobalRead (rt27) f "DEFAULT_VERSION" (g28)) →
    (ConcreteAttrWrite (rt27) (rt30) (arg0) "extract_version" (g28)) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "reserved" (Val.int 0)) →
    (ConcreteAttrWrite (rt31) (rt32) (arg0) "flag_bits" (Val.int 0)) →
    (ConcreteAttrWrite (rt32) (rt33) (arg0) "volume" (Val.int 0)) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "internal_attr" (Val.int 0)) →
    (ConcreteAttrWrite (rt34) (rt35) (arg0) "external_attr" (Val.int 0)) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "compress_size" (Val.int 0)) →
    (ConcreteAttrWrite (rt36) (rt37) (arg0) "file_size" (Val.int 0)) →
    (ConcreteAttrWrite (rt37) (rt38) (arg0) "_end_offset" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 70) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt1 rt5 rt6 rt7 rt14 rt15 rt16 rt17 rt24 rt27 rt30 rt31 rt32 rt33 rt34 rt35 rt36 rt37 rt38 arg1 arg0 g2 call4 arg2 res8 g12 g18 a21 g25 g28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hlg_4 hcall_0 hp_8 hp_9 hsa_10 hsa_11 hbo_12 hcm_13 hlg_14 hsa_15 hsa_16 hsa_17 hsa_18 hlg_19 hga_20 hcm_21 hsa_22 hlg_23 hsa_24 hlg_25 hsa_26 hsa_27 hsa_28 hsa_29 hsa_30 hsa_31 hsa_32 hsa_33 hsa_34
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt13 := rt10
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  let rt26 := rt24
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo___init___L450_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt7 rt9 rt10 rt13 rt14 rt15 rt16 rt17 rt19 rt20 rt22 rt24 rt26 rt27 rt29 rt30 rt31 rt32 rt33 rt34 rt35 rt36 rt37 rt38 arg1 arg0 g2 call4 arg2 res8 g12 g18 a21 g25 g28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt33 : Rt) (rt50 : Rt) (rt55 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (a12 : Val) (g13 : Val) (a18 : Val) (res19 : Val) (a22 : Val) (res23 : Val) (m30 : Val) (call32 : Val) (a37 : Val) (a43 : Val) (m47 : Val) (call49 : Val) (m52 : Val) (call54 : Val) (cv5 : String) (cv9 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo___repr___L496_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (.str cv5)) →
    (ConcreteAttrRead2 (rt6) (arg0) "filename" (a8)) →
    (ConcreteExtRepr ext (a8) (rt6) (rt10) (.str cv9)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg0) "compress_type" (a12)) →
    (ConcreteGlobalRead ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) f "ZIP_STORED" (g13)) →
    (ConcreteCompare 119 (a12) (g13) (.bool false)) →
    (ConcreteAttrRead2 ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg0) "external_attr" (a18)) →
    (ConcreteBinOp2 ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) 9 (a18) (Val.int 16) (res19)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg0) "external_attr" (a22)) →
    (ConcreteBinOp2 ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) 1 (a22) (.int (65535)) (res23)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (res19) false) →
    (ConcreteTruthy ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (res23) false) →
    (ConcreteMethodRead ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg0) "is_dir" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) ({ rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt33) (call32) true) →
    (ConcreteAttrRead2 (rt33) (arg0) "file_size" (a37)) →
    (ConcreteTruthy (rt33) (a37) false) →
    (ConcreteTruthy (rt33) (call32) true) →
    (ConcreteAttrRead2 (rt33) (arg0) "compress_size" (a43)) →
    (ConcreteTruthy (rt33) (a43) false) →
    (ConcreteMethodRead (rt33) (.ref (rt10).heap.size) "append" (m47)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [.str ">"])) ([]) (rt33) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteMethodRead (rt50) (.str "") "join" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [.ref (rt10).heap.size])) ([]) (rt50) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 65) f none rt = .ok (call54) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt6 rt10 rt33 rt50 rt55 arg0 a2 a4 a8 a12 g13 a18 res19 a22 res23 m30 call32 a37 a43 m47 call49 m52 call54 cv5 cv9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hst_3 hga_4 hrp_5 hp_6 hga_7 hlg_8 hcm_9 hga_10 hbo_11 hp_12 hga_13 hbo_14 hp_15 htr_16 htr_17 hgm_18 hcall_0 hp_22 hp_23 htr_24 hga_25 htr_26 htr_27 hga_28 htr_29 hgm_30 hcall_1 hp_34 hgm_35 hcall_2 hp_39
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt6
  let rt11 := { rt10 with heap := (rt10).heap.push (.list ([.str (String.join (([Val.str "<", Val.str cv5, Val.str " filename=", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }
  let rt14 := rt11
  let rt15 := rt14
  let rt17 := rt15
  let rt20 := rt17
  let rt21 := rt20
  let rt24 := rt21
  let rt26 := rt24
  let rt28 := rt26
  let rt29 := rt28
  let rt35 := rt33
  let rt36 := rt35
  let rt39 := rt36
  let rt41 := rt39
  let rt42 := rt41
  let rt45 := rt42
  let rt46 := rt45
  let rt51 := rt50
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo___repr___L496_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt15 rt17 rt20 rt21 rt24 rt26 rt28 rt29 rt33 rt35 rt36 rt39 rt41 rt42 rt45 rt46 rt50 rt51 rt55 arg0 a2 a4 a8 a12 g13 a18 res19 a22 res23 m30 .null call32 a37 a43 m47 .null call49 m52 .null call54 cv5 cv9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_22 hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_39

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (k_2 : Val) (k_7 : Val) (k_8 : Val) (k_15 : Val) (k_16 : Val) (k_19 : Val) (k_22 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo__decodeExtra_L578_code k_2 k_7 k_8 k_15 k_16 k_19 k_22)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "extra" (a2)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "struct" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "unpack" (a6)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 188 (call9) (Val.int 4) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt10 k_2 k_7 k_8 k_15 k_16 k_19 k_22 arg0 a2 g3 a6 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hga_4 hp_5 hlg_6 hcall_0 hp_10 hcm_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo__decodeExtra_L578_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt11 k_2 k_7 k_8 k_15 k_16 k_19 k_22 arg0 a2 g3 a6 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt16 : Rt) (rt24 : Rt) (rt32 : Rt) (rt54 : Rt) (rt58 : Rt) (rt74 : Rt) (rt81 : Rt) (rt86 : Rt) (k_1 : Val) (k_4 : Val) (k_7 : Val) (k_8 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (g17 : Val) (a20 : Val) (a22 : Val) (call23 : Val) (g25 : Val) (a28 : Val) (a30 : Val) (call31 : Val) (res33 : Val) (arg3 : Val) (arg2 : Val) (g39 : Val) (a42 : Val) (m44 : Val) (g46 : Val) (a49 : Val) (m51 : Val) (call53 : Val) (res55 : Val) (call57 : Val) (res59 : Val) (g61 : Val) (a64 : Val) (g65 : Val) (a68 : Val) (arg0 : Val) (call73 : Val) (a76 : Val) (res77 : Val) (res79 : Val) (a85 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo_from_file_L624_code k_1 k_4 k_7 k_8)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "PathLike" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "os" (g11)) →
    (ConcreteAttrRead2 (rt8) (g11) "stat" (a14)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [arg1])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "stat" (g17)) →
    (ConcreteAttrRead2 (rt16) (g17) "S_ISDIR" (a20)) →
    (ConcreteAttrRead2 (rt16) (call15) "st_mode" (a22)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [a22])) ([]) (rt16) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "time" (g25)) →
    (ConcreteAttrRead2 (rt24) (g25) "localtime" (a28)) →
    (ConcreteAttrRead2 (rt24) (call15) "st_mtime" (a30)) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [a30])) ([]) (rt24) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt32) 26 (call31) (k_1) (res33)) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt32) (arg3) true) →
    (ConcreteTruthy (rt32) (arg3) true) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt32) f "os" (g39)) →
    (ConcreteAttrRead2 (rt32) (g39) "path" (a42)) →
    (ConcreteMethodRead (rt32) (a42) "normpath" (m44)) →
    (ConcreteGlobalRead (rt32) f "os" (g46)) →
    (ConcreteAttrRead2 (rt32) (g46) "path" (a49)) →
    (ConcreteMethodRead (rt32) (a49) "splitdrive" (m51)) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [arg2])) ([]) (rt32) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (ConcreteBinOp2 (rt54) 26 (call53) (Val.int 1) (res55)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [res55])) ([]) (rt54) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt58) 26 (call57) (Val.int 0) (res59)) →
    (ConcreteGlobalRead (rt58) f "os" (g61)) →
    (ConcreteAttrRead2 (rt58) (g61) "sep" (a64)) →
    (ConcreteGlobalRead (rt58) f "os" (g65)) →
    (ConcreteAttrRead2 (rt58) (g65) "altsep" (a68)) →
    (ConcreteContains ({ rt58 with heap := (rt58).heap.push (.tuple ([a64, a68] : List Val).toArray) }) (.ref (rt58).heap.size) (res59) false) →
    (ConcreteTruthy ({ rt58 with heap := (rt58).heap.push (.tuple ([a64, a68] : List Val).toArray) }) (call23) false) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [call57, res33])) ([]) ({ rt58 with heap := (rt58).heap.push (.tuple ([a64, a68] : List Val).toArray) }) (rt74) (call73)) →
    (rt74.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteAttrRead2 (rt74) (call15) "st_mode" (a76)) →
    (ConcreteBinOp2 (rt74) 1 (a76) (.int (65535)) (res77)) →
    (ConcreteBinOp2 (rt74) 3 (res77) (Val.int 16) (res79)) →
    (ConcreteAttrWrite (rt74) (rt81) (call73) "external_attr" (res79)) →
    (ConcreteTruthy (rt81) (call23) false) →
    (ConcreteAttrRead2 (rt81) (call15) "st_size" (a85)) →
    (ConcreteAttrWrite (rt81) (rt86) (call73) "file_size" (a85)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 88) f none rt = .ok (call73) { rt86 with pyRecursionRemaining := (rt86).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt8 rt16 rt24 rt32 rt54 rt58 rt74 rt81 rt86 k_1 k_4 k_7 k_8 g1 arg1 g3 a6 call7 g11 a14 call15 g17 a20 a22 call23 g25 a28 a30 call31 res33 arg3 arg2 g39 a42 m44 g46 a49 m51 call53 res55 call57 res59 g61 a64 g65 a68 arg0 call73 a76 res77 res79 a85 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hga_6 hcall_0 hp_10 htr_11 hlg_12 hga_13 hcall_1 hp_17 hp_18 hlg_19 hga_20 hga_21 hcall_2 hp_25 hp_26 hlg_27 hga_28 hga_29 hcall_3 hp_33 hp_34 hbo_35 hp_36 htr_37 htr_38 hp_39 hlg_40 hga_41 hgm_42 hlg_43 hga_44 hgm_45 hcall_4 hp_49 hbo_50 hcall_5 hp_54 hp_55 hbo_56 hlg_57 hga_58 hlg_59 hga_60 hct_61 htr_62 hcall_6 hp_66 hp_67 hga_68 hbo_69 hbo_70 hsa_71 htr_72 hga_73 hsa_74
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt18 := rt16
  let rt19 := rt18
  let rt21 := rt19
  let rt26 := rt24
  let rt27 := rt26
  let rt29 := rt27
  let rt34 := rt32
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt41 := rt40
  let rt43 := rt41
  let rt47 := rt43
  let rt48 := rt47
  let rt50 := rt48
  let rt56 := rt54
  let rt60 := rt58
  let rt62 := rt60
  let rt63 := rt62
  let rt66 := rt63
  let rt67 := rt66
  let rt70 := { rt67 with heap := (rt67).heap.push (.tuple ([a64, a68] : List Val).toArray) }
  let rt72 := rt70
  let rt75 := rt74
  let rt78 := rt75
  let rt80 := rt78
  let rt83 := rt81
  let rt84 := rt83
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py_ZipInfo_from_file_L624_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt18 rt19 rt21 rt24 rt26 rt27 rt29 rt32 rt34 rt36 rt38 rt40 rt41 rt43 rt47 rt48 rt50 rt54 rt56 rt58 rt60 rt62 rt63 rt66 rt67 rt70 rt72 rt74 rt75 rt78 rt80 rt81 rt83 rt84 rt86 k_1 k_4 k_7 k_8 g1 arg1 g3 a6 call7 g11 a14 call15 g17 a20 a22 call23 g25 a28 a30 call31 res33 arg3 arg2 g39 a42 m44 .null g46 a49 m51 .null call53 res55 call57 res59 g61 a64 g65 a68 arg0 call73 a76 res77 res79 a85
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 hp_34 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_49 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_50) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_54 hp_55 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_56) (concrete_loadGlobal_of_read _ _ _ _ hlg_57) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_58) (concrete_loadGlobal_of_read _ _ _ _ hlg_59) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_60) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_61) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_62) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_66 hp_67 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_68) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_69) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_70) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_71) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_72) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_73) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_74)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (g1 : Val) (res3 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__EndRecData64_L285_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sizeEndCentDir64Locator" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (arg1) (g1) (res3)) →
    (1 < f.fast.size) →
    (ConcreteCompare 18 (res3) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (arg2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt arg1 g1 res3 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hbo_3 hp_4 hcm_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__EndRecData64_L285_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 arg1 g1 res3 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt19 : Rt) (rt26 : Rt) (rt30 : Rt) (rt46 : Rt) (rt51 : Rt) (rt62 : Rt) (rt69 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (g14 : Val) (neg16 : Val) (call18 : Val) (m21 : Val) (g23 : Val) (call25 : Val) (g27 : Val) (call29 : Val) (g31 : Val) (g35 : Val) (g37 : Val) (res39 : Val) (g41 : Val) (res43 : Val) (call45 : Val) (m48 : Val) (call50 : Val) (m53 : Val) (g55 : Val) (g57 : Val) (res59 : Val) (call61 : Val) (m64 : Val) (g66 : Val) (call68 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__EndRecData_L345_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "seek" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [Val.int 0, Val.int 2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "tell" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg0) "seek" (m12)) →
    (ConcreteGlobalRead (rt10) f "sizeEndCentDir" (g14)) →
    (ConcreteNeg (g14) (neg16)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [neg16, Val.int 2])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (arg0) "read" (m21)) →
    (ConcreteGlobalRead (rt19) f "sizeEndCentDir" (g23)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [g23])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt26) f "len" (g27)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [call25])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteGlobalRead (rt30) f "sizeEndCentDir" (g31)) →
    (ConcreteCompare 88 (call29) (g31) (.bool false)) →
    (ConcreteGlobalRead (rt30) f "max" (g35)) →
    (ConcreteGlobalRead (rt30) f "ZIP_MAX_COMMENT" (g37)) →
    (ConcreteBinOp2 (rt30) 10 (call9) (g37) (res39)) →
    (ConcreteGlobalRead (rt30) f "sizeEndCentDir" (g41)) →
    (ConcreteBinOp2 (rt30) 10 (res39) (g41) (res43)) →
    (ConcreteExtCall2 ext (g35) ((withSelf (.null) [res43, Val.int 0])) ([]) (rt30) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt46) (arg0) "seek" (m48)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [call45, Val.int 0])) ([]) (rt46) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteMethodRead (rt51) (arg0) "read" (m53)) →
    (ConcreteGlobalRead (rt51) f "ZIP_MAX_COMMENT" (g55)) →
    (ConcreteGlobalRead (rt51) f "sizeEndCentDir" (g57)) →
    (ConcreteBinOp2 (rt51) 0 (g55) (g57) (res59)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [res59])) ([]) (rt51) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt62) (call61) "rfind" (m64)) →
    (ConcreteGlobalRead (rt62) f "stringEndArchive" (g66)) →
    (ConcreteExtCall2 ext (m64) ((withSelf (.null) [g66])) ([]) (rt62) (rt69) (call68)) →
    (rt69.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteCompare 188 (call68) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 64) f none rt = .ok (.none) { rt69 with pyRecursionRemaining := (rt69).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 rt10 rt19 rt26 rt30 rt46 rt51 rt62 rt69 k_1 arg0 m2 call4 m7 call9 m12 g14 neg16 call18 m21 g23 call25 g27 call29 g31 g35 g37 res39 g41 res43 call45 m48 call50 m53 g55 g57 res59 call61 m64 g66 call68 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hp_11 hgm_12 hlg_13 hng_14 hcall_2 hp_18 hgm_19 hlg_20 hcall_3 hp_24 hp_25 hlg_26 hcall_4 hp_30 hlg_31 hcm_32 hlg_33 hlg_34 hbo_35 hlg_36 hbo_37 hcall_5 hp_41 hp_42 hgm_43 hcall_6 hp_47 hgm_48 hlg_49 hlg_50 hbo_51 hcall_7 hp_55 hp_56 hgm_57 hlg_58 hcall_8 hp_62 hp_63 hcm_64
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt15 := rt11
  let rt17 := rt15
  let rt20 := rt19
  let rt24 := rt20
  let rt28 := rt26
  let rt32 := rt30
  let rt33 := rt32
  let rt36 := rt33
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  let rt47 := rt46
  let rt52 := rt51
  let rt56 := rt52
  let rt58 := rt56
  let rt60 := rt58
  let rt63 := rt62
  let rt67 := rt63
  let rt70 := rt69
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__EndRecData_L345_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt17 rt19 rt20 rt24 rt26 rt28 rt30 rt32 rt33 rt36 rt38 rt40 rt42 rt44 rt46 rt47 rt51 rt52 rt56 rt58 rt60 rt62 rt63 rt67 rt69 rt70 k_1 arg0 m2 .null call4 m7 .null call9 m12 .null g14 neg16 call18 m21 .null g23 call25 g27 call29 g31 g35 g37 res39 g41 res43 call45 m48 .null call50 m53 .null g55 g57 res59 call61 m64 .null g66 call68
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 hp_42 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_51) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_55 hp_56 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_57) (concrete_loadGlobal_of_read _ _ _ _ hlg_58) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62 hp_63 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_64)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Extra___new___L202_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__new__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg0, arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Extra___new___L202_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (rt15 : Rt) (k_0 : Val) (arg0 : Val) (ev1 : Val) (g3 : Val) (a6 : Val) (arg1 : Val) (res10 : Val) (sl12 : Val) (call14 : Val) (res16 : Val) (sl18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Extra_read_one_L209_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "FIELD_STRUCT" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "struct" (g3)) →
    (ConcreteAttrRead2 (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) (g3) "error" (a6)) →
    (checkExceptTypeValid (a6) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt7) →
    (givenMatches (ev1) 8 (a6) (rt7) = .ok true rt9) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)) 0 (Val.int 4) (Val.int 0) (res10)) →
    (ConcreteGetItem ({ setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with heap := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).heap.push (.slice (.none) (res10) .none) }) (arg1) (.ref (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).heap.size) (sl12)) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [sl12, .none])) ([]) ({ setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with heap := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).heap.push (.slice (.none) (res10) .none) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteBinOp2 (rt15) 0 (Val.int 4) (Val.int 0) (res16)) →
    (ConcreteGetItem ({ rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) }) (arg1) (.ref (rt15).heap.size) (sl18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.ref ({ rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) }).heap.size) { { { rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) } with heap := ({ rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) }).heap.push (.tuple ([call14, sl18] : List Val).toArray) } with pyRecursionRemaining := ({ { rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) } with heap := ({ rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) }).heap.push (.tuple ([call14, sl18] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt2 rt7 rt9 rt15 k_0 arg0 ev1 g3 a6 arg1 res10 sl12 call14 res16 sl18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2 hlg_3 hga_4 hp_5 hp_6 hp_7 hp_8 hbo_9 hgi_10 hcall_0 hp_14 hbo_15 hgi_16
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt5 := rt4
  let rt11 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)
  let rt13 := { rt11 with heap := (rt11).heap.push (.slice (.none) (res10) .none) }
  let rt17 := rt15
  let rt19 := { rt17 with heap := (rt17).heap.push (.slice (res16) (.none) .none) }
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Extra_read_one_L209_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 k_0 arg0 ev1 g3 a6 arg1 res10 sl12 call14 res16 sl18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P ext ctx _ _ _ _ _ hgae_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_16)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__SharedFile___init___L902_code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_file" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_pos" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_close" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_lock" (arg4)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_writing" (arg5)) →
    (ConcreteAttrRead2 (rt5) (arg1) "seekable" (a7)) →
    (ConcreteAttrWrite (rt5) (rt8) (arg0) "seekable" (a7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt8 arg1 arg0 arg2 arg3 arg4 arg5 a7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hga_11 hsa_12
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__SharedFile___init___L902_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 arg1 arg0 arg2 arg3 arg4 arg5 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Tellable_close_L960_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fp" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "close" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Tellable_close_L960_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Tellable_flush_L957_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fp" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "flush" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Tellable_flush_L957_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (a9 : Val) (res10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Tellable_write_L949_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fp" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "write" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "offset" (a9)) →
    (ConcreteBinOp2 (rt7) 13 (a9) (call6) (res10)) →
    (ConcreteAttrWrite (rt7) (rt12) (arg0) "offset" (res10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call6) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt7 rt12 arg0 a2 m4 arg1 call6 a9 res10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hbo_10 hsa_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__Tellable_write_L949_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt12 arg0 a2 m4 .null arg1 call6 a9 res10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (k_4 : Val) (k_5 : Val) (k_6 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (ev10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__ZipDecrypter_L721_code k_4 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg5)) } = rt3) →
    (5 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg6)) } = rt4) →
    (6 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg7)) } = rt5) →
    (7 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg8)) } = rt6) →
    (8 < f.fast.size) →
    (cellSet (Val.ref (rt2).heap.size) (.int (305419896)) (rt6) = .ok () rt7) →
    (cellSet (Val.ref (rt3).heap.size) (.int (591751049)) (rt7) = .ok () rt8) →
    (cellSet (Val.ref (rt4).heap.size) (.int (878082192)) (rt8) = .ok () rt9) →
    (ConcreteGlobalMiss (rt9) (rt11) f "_crctable" (ev10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .error (.exc (ev10)) (excFinalRt P { f with instrPtr := 14 } (ev10) (rt11))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt11 k_4 k_5 k_6 arg3 arg4 arg5 arg6 arg7 arg8 ev10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hlge_21
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__ZipDecrypter_L721_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt11 k_4 k_5 k_6 arg3 arg4 arg5 arg6 arg7 arg8 ev10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_21)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (arg2 : Val) (arg0 : Val) (arg3 : Val) (arg1 : Val) (g4 : Val) (a7 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__ZipWriteFile___init___L1326_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_zinfo" (arg2)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_zip64" (arg3)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_zipfile" (arg1)) →
    (ConcreteGlobalRead (rt3) f "_get_compressor" (g4)) →
    (ConcreteAttrRead2 (rt3) (arg2) "compress_type" (a7)) →
    (ConcreteAttrRead2 (rt3) (arg2) "compress_level" (a9)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [a7, a9])) ([]) (rt3) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_compressor" (call10)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_file_size" (Val.int 0)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_compress_size" (Val.int 0)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_crc" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt1 rt2 rt3 rt11 rt12 rt13 rt14 rt15 arg2 arg0 arg3 arg1 g4 a7 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6 hlg_7 hga_8 hga_9 hcall_0 hp_13 hsa_14 hsa_15 hsa_16 hsa_17
  let rt5 := rt3
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__ZipWriteFile___init___L1326_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt8 rt11 rt12 rt13 rt14 rt15 arg2 arg0 arg3 arg1 g4 a7 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__check_compression_L840_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ZIP_STORED" (g1)) →
    (ConcreteCompare 88 (arg0) (g1) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt arg0 g1 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcm_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__check_compression_L840_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 arg0 g1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (k_1 : Val) (arg0 : Val) (g1 : Val) (arg1 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__get_compressor_L863_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ZIP_DEFLATED" (g1)) →
    (ConcreteCompare 88 (arg0) (g1) (.bool true)) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "compressobj" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "DEFLATED" (a12)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [arg1, a12, .int (-15)])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt14 k_1 arg0 g1 arg1 g5 a8 g9 a12 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcm_3 hp_4 hlg_5 hga_6 hlg_7 hga_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__get_compressor_L863_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 k_1 arg0 g1 arg1 g5 a8 g9 a12 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__get_decompressor_L881_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_check_compression" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "ZIP_STORED" (g5)) →
    (ConcreteCompare 88 (arg0) (g5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__get_decompressor_L881_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 g1 arg0 call3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (g1 : Val) (res3 : Val) (g5 : Val) (res7 : Val) (g9 : Val) (res11 : Val) (res13 : Val) (res15 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__handle_prepended_data_L272_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ECD_SIZE" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (g1) (res3)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ECD_OFFSET" (g5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (g5) (res7)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ECD_LOCATION" (g9)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (g9) (res11)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (res11) (res3) (res13)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (res13) (res7) (res15)) →
    (4 < f.fast.size) →
    (ConcreteCompare 148 (arg1) (Val.int 2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 25) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res7, res15] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res7, res15] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt arg0 g1 res3 g5 res7 g9 res11 res13 res15 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hbo_3 hp_4 hlg_5 hbo_6 hp_7 hlg_8 hbo_9 hbo_10 hbo_11 hp_12 hcm_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__handle_prepended_data_L272_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 arg0 g1 res3 g5 res7 g9 res11 res13 res15 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_13)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val) (call8 : Val) (g12 : Val) (a15 : Val) (g18 : Val) (a21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__sanitize_filename_L404_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "find" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "chr" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 188 (call8) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt9) f "os" (g12)) →
    (ConcreteAttrRead2 (rt9) (g12) "sep" (a15)) →
    (ConcreteCompare 119 (a15) (.str "/") (.bool false)) →
    (ConcreteGlobalRead (rt9) f "os" (g18)) →
    (ConcreteAttrRead2 (rt9) (g18) "altsep" (a21)) →
    (ConcreteTruthy (rt9) (a21) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (arg0) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt7 rt9 arg0 m2 g4 call6 call8 g12 a15 g18 a21 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 hcall_1 hp_10 hp_11 hcm_12 hlg_13 hga_14 hcm_15 hlg_16 hga_17 htr_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt10 := rt9
  let rt13 := rt10
  let rt14 := rt13
  let rt16 := rt14
  let rt19 := rt16
  let rt20 := rt19
  let rt23 := rt20
  have hw := (PyLean.Bytecode.Wave22bw.w22bw_Lib_zipfile___init___py__sanitize_filename_L404_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt14 rt16 rt19 rt20 rt23 arg0 m2 .null g4 call6 call8 g12 a15 g18 a21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt17 : Rt) (rt26 : Rt) (rt31 : Rt) (rt40 : Rt) (rt45 : Rt) (rt56 : Rt) (k_7 : Val) (mod1 : Val) (mod3 : Val) (arg1 : Val) (res5 : Val) (res7 : Val) (g9 : Val) (a12 : Val) (m14 : Val) (call16 : Val) (res18 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (m28 : Val) (call30 : Val) (arg0 : Val) (a33 : Val) (m37 : Val) (call39 : Val) (m42 : Val) (call44 : Val) (a47 : Val) (m49 : Val) (res51 : Val) (res53 : Val) (call55 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_PyZipFile__get_code_L2328_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "importlib._bootstrap_external" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "importlib.machinery" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 0 (arg1) (.str ".py") (res5)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 0 (arg1) (.str ".pyc") (res7)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "os" (g9)) →
    (ConcreteAttrRead2 (rt4) (g9) "path" (a12)) →
    (ConcreteMethodRead (rt4) (a12) "split" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [res7])) ([]) (rt4) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteBinOp2 (rt17) 26 (call16) (Val.int 1) (res18)) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt17) (mod3) "machinery" (a21)) →
    (ConcreteMethodRead (rt17) (a21) "SourceFileLoader" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.str "<py_compile>", res5])) ([]) (rt17) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt26) (call25) "get_data" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [res5])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteAttrRead2 (rt31) (arg0) "debug" (a33)) →
    (ConcreteTruthy (rt31) (a33) false) →
    (ConcreteMethodRead (rt31) (call25) "source_to_code" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [call30, res18])) ([]) (rt31) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt40) (call25) "path_stats" (m42)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [res5])) ([]) (rt40) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteAttrRead2 (rt45) (mod3) "_bootstrap_external" (a47)) →
    (ConcreteMethodRead (rt45) (a47) "_code_to_timestamp_pyc" (m49)) →
    (ConcreteBinOp2 (rt45) 26 (call44) (.str "mtime") (res51)) →
    (ConcreteBinOp2 (rt45) 26 (call44) (.str "size") (res53)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [call39, res51, res53])) ([]) (rt45) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteTruthy (rt56) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 70) f none rt = .ok (.ref (rt56).heap.size) { { rt56 with heap := (rt56).heap.push (.tuple ([res18, call55] : List Val).toArray) } with pyRecursionRemaining := ({ rt56 with heap := (rt56).heap.push (.tuple ([res18, call55] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt2 rt4 rt17 rt26 rt31 rt40 rt45 rt56 k_7 mod1 mod3 arg1 res5 res7 g9 a12 m14 call16 res18 a21 m23 call25 m28 call30 arg0 a33 m37 call39 m42 call44 a47 m49 res51 res53 call55 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hp_4 him_5 hp_6 hbo_7 hp_8 hbo_9 hp_10 hlg_11 hga_12 hgm_13 hcall_0 hp_17 hbo_18 hp_19 hga_20 hgm_21 hcall_1 hp_25 hp_26 hgm_27 hcall_2 hp_31 hp_32 hga_33 htr_34 hgm_35 hcall_3 hp_39 hp_40 hgm_41 hcall_4 hp_45 hp_46 hga_47 hgm_48 hbo_49 hbo_50 hcall_5 hp_54 hp_55 htr_56
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  let rt27 := rt26
  let rt32 := rt31
  let rt35 := rt32
  let rt36 := rt35
  let rt41 := rt40
  let rt46 := rt45
  let rt48 := rt46
  let rt52 := rt48
  let rt54 := rt52
  let rt58 := rt56
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_PyZipFile__get_code_L2328_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt17 rt19 rt20 rt22 rt26 rt27 rt31 rt32 rt35 rt36 rt40 rt41 rt45 rt46 rt48 rt52 rt54 rt56 rt58 k_7 mod1 mod3 arg1 res5 res7 g9 a12 m14 .null call16 res18 a21 m23 .null call25 m28 .null call30 arg0 a33 m37 .null call39 m42 .null call44 a47 m49 .null res51 res53 call55 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_5 fr)) hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_39 hp_40 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_45 hp_46 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_50) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_54 hp_55 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_56)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (k_10 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (arg3 : Val) (call9 : Val) (arg0 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_PyZipFile_writepy_L2248_code k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fspath" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt6) (arg3) true) →
    (ConcreteExtCall2 ext (arg3) ((withSelf (.null) [call5])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "debug" (a14)) →
    (ConcreteTruthy (rt10) (a14) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 rt10 k_10 g1 a4 arg1 call5 arg3 call9 arg0 a14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hp_9 htr_10 hcall_1 hp_14 htr_15 hga_16 htr_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_PyZipFile_writepy_L2248_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt13 rt16 k_10 g1 a4 arg1 call5 arg3 call9 arg0 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_2 : Val) (k_5 : Val) (k_6 : Val) (arg11 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile__extract_member_L1918_code k_2 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[11]? = some arg11) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg11)) } = rt1) →
    (11 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "isinstance" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt1 rt3 k_2 k_5 k_6 arg11 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile__extract_member_L1918_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 k_5 k_6 arg11 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (res7 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile__fpclose_L2232_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fileRefCnt" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fileRefCnt" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (a6) (Val.int 1) (res7)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "_fileRefCnt" (res7)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_fileRefCnt" (a11)) →
    (ConcreteTruthy (rt9) (a11) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt9 arg0 a2 a6 res7 a11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hbo_4 hsa_5 hga_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile__fpclose_L2232_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt8 rt9 rt10 rt13 arg0 a2 a6 res7 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_7)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt28 : Rt) (rt31 : Rt) (rt33 : Rt) (rt44 : Rt) (rt45 : Rt) (rt56 : Rt) (rt57 : Rt) (rt64 : Rt) (rt69 : Rt) (rt79 : Rt) (rt81 : Rt) (rt88 : Rt) (rt89 : Rt) (rt91 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (m10 : Val) (call12 : Val) (arg0 : Val) (a17 : Val) (a21 : Val) (a25 : Val) (sm26 : Val) (sself27 : Val) (sm29 : Val) (sself30 : Val) (call32 : Val) (a35 : Val) (a39 : Val) (m41 : Val) (call43 : Val) (a47 : Val) (g48 : Val) (m53 : Val) (call55 : Val) (a59 : Val) (m61 : Val) (call63 : Val) (a66 : Val) (a68 : Val) (a71 : Val) (m73 : Val) (m76 : Val) (call78 : Val) (call80 : Val) (a83 : Val) (m85 : Val) (call87 : Val) (call90 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile_mkdir_L2066_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ZipInfo" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg1) "is_dir" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteAttrRead2 (rt13) (arg0) "fp" (a17)) →
    (ConcreteTruthy (rt13) (a17) true) →
    (ConcreteAttrRead2 (rt13) (arg0) "_writing" (a21)) →
    (ConcreteTruthy (rt13) (a21) false) →
    (ConcreteAttrRead2 (rt13) (arg0) "_lock" (a25)) →
    (ConcreteExtLookupSpecial ext (a25) (specialName 1) (rt13) (rt28) (some (sm26, sself27))) →
    (ConcreteExtLookupSpecial ext (a25) (specialName 0) (rt28) (rt31) (some (sm29, sself30))) →
    (ConcreteExtCall2 ext (sm29) ((withSelf (sself30) [])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrRead2 (rt33) (arg0) "_seekable" (a35)) →
    (ConcreteTruthy (rt33) (a35) false) →
    (ConcreteAttrRead2 (rt33) (arg0) "fp" (a39)) →
    (ConcreteMethodRead (rt33) (a39) "tell" (m41)) →
    (ConcreteExtCall2 ext (m41) ((withSelf (.null) [])) ([]) (rt33) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteAttrWrite (rt44) (rt45) (arg1) "header_offset" (call43)) →
    (ConcreteAttrRead2 (rt45) (arg1) "compress_type" (a47)) →
    (ConcreteGlobalRead (rt45) f "ZIP_LZMA" (g48)) →
    (ConcreteCompare 88 (a47) (g48) (.bool false)) →
    (ConcreteMethodRead (rt45) (arg0) "_writecheck" (m53)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [arg1])) ([]) (rt45) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteAttrWrite (rt56) (rt57) (arg0) "_didModify" (.bool true)) →
    (ConcreteAttrRead2 (rt57) (arg0) "filelist" (a59)) →
    (ConcreteMethodRead (rt57) (a59) "append" (m61)) →
    (ConcreteExtCall2 ext (m61) ((withSelf (.null) [arg1])) ([]) (rt57) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteAttrRead2 (rt64) (arg0) "NameToInfo" (a66)) →
    (ConcreteAttrRead2 (rt64) (arg1) "filename" (a68)) →
    (ConcreteSetItem (rt64) (rt69) (a66) (a68) (arg1)) →
    (ConcreteAttrRead2 (rt69) (arg0) "fp" (a71)) →
    (ConcreteMethodRead (rt69) (a71) "write" (m73)) →
    (ConcreteMethodRead (rt69) (arg1) "FileHeader" (m76)) →
    (ConcreteExtCall2 ext (m76) ((withSelf (.null) [.bool false])) ([]) (rt69) (rt79) (call78)) →
    (rt79.pendingExc = .null) →
    (ConcreteExtCall2 ext (m73) ((withSelf (.null) [call78])) ([]) (rt79) (rt81) (call80)) →
    (rt81.pendingExc = .null) →
    (ConcreteAttrRead2 (rt81) (arg0) "fp" (a83)) →
    (ConcreteMethodRead (rt81) (a83) "tell" (m85)) →
    (ConcreteExtCall2 ext (m85) ((withSelf (.null) [])) ([]) (rt81) (rt88) (call87)) →
    (rt88.pendingExc = .null) →
    (ConcreteAttrWrite (rt88) (rt89) (arg0) "start_dir" (call87)) →
    (ConcreteExtCall2 ext (sm26) ((withSelf (sself27) [.none, .none, .none])) ([]) (rt89) (rt91) (call90)) →
    (rt91.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 89) f none rt = .ok (.none) { rt91 with pyRecursionRemaining := (rt91).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt6 rt13 rt28 rt31 rt33 rt44 rt45 rt56 rt57 rt64 rt69 rt79 rt81 rt88 rt89 rt91 g1 arg1 g3 call5 m10 call12 arg0 a17 a21 a25 sm26 sself27 sm29 sself30 call32 a35 a39 m41 call43 a47 g48 m53 call55 a59 m61 call63 a66 a68 a71 m73 m76 call78 call80 a83 m85 call87 call90 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hp_9 hgm_10 hcall_1 hp_14 htr_15 hga_16 htr_17 hga_18 htr_19 hga_20 hls_21 hls_22 hcall_2 hp_26 hga_27 htr_28 hga_29 hgm_30 hcall_3 hp_34 hsa_35 hga_36 hlg_37 hcm_38 hgm_39 hcall_4 hp_43 hsa_44 hga_45 hgm_46 hcall_5 hp_50 hga_51 hga_52 hsi_53 hga_54 hgm_55 hgm_56 hcall_6 hp_60 hcall_7 hp_64 hga_65 hgm_66 hcall_8 hp_70 hsa_71 hcall_9 hp_75
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  let rt20 := rt19
  let rt23 := rt20
  let rt24 := rt23
  let rt34 := rt33
  let rt37 := rt34
  let rt38 := rt37
  let rt40 := rt38
  let rt46 := rt45
  let rt49 := rt46
  let rt50 := rt49
  let rt52 := rt50
  let rt58 := rt57
  let rt60 := rt58
  let rt65 := rt64
  let rt67 := rt65
  let rt70 := rt69
  let rt72 := rt70
  let rt75 := rt72
  let rt82 := rt81
  let rt84 := rt82
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile_mkdir_L2066_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt16 rt19 rt20 rt23 rt24 rt28 rt31 rt33 rt34 rt37 rt38 rt40 rt44 rt45 rt46 rt49 rt50 rt52 rt56 rt57 rt58 rt60 rt64 rt65 rt67 rt69 rt70 rt72 rt75 rt79 rt81 rt82 rt84 rt88 rt89 rt91 g1 arg1 g3 call5 m10 .null call12 arg0 a17 a21 a25 sm26 sself27 sm29 sself30 call32 a35 a39 m41 .null call43 a47 g48 m53 .null call55 a59 m61 .null call63 a66 a68 a71 m73 .null m76 .null call78 call80 a83 m85 .null call87 call90
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_21) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_50 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_53) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_54) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_55) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_56) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_60 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_64 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_66) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_70 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_71) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_75

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt18 : Rt) (rt23 : Rt) (rt26 : Rt) (rt27 : Rt) (rt32 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (g9 : Val) (m12 : Val) (arg1 : Val) (arg2 : Val) (a15 : Val) (callkw17 : Val) (m20 : Val) (call22 : Val) (m29 : Val) (call31 : Val) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile_write_L2000_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fp" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_writing" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ZipInfo" (g9)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "from_file" (m12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_strict_timestamps" (a15)) →
    (kwNames (k_3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw16 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1, arg2, a15])) (kw16) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt18) (callkw17) "is_dir" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteTruthy (rt23) (call22) true) →
    (ConcreteAttrWrite (rt23) (rt26) (callkw17) "compress_size" (Val.int 0)) →
    (ConcreteAttrWrite (rt26) (rt27) (callkw17) "CRC" (Val.int 0)) →
    (ConcreteMethodRead (rt27) (arg0) "mkdir" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [callkw17])) ([]) (rt27) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt18 rt23 rt26 rt27 rt32 k_3 arg0 a2 a6 g9 m12 arg1 arg2 a15 callkw17 m20 call22 m29 call31 kw16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hga_5 htr_6 hlg_7 hgm_8 hga_9 hp_10 hcall_0 hp_14 hp_15 hgm_16 hcall_1 hp_20 htr_21 hsa_22 hsa_23 hgm_24 hcall_2 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt19 := rt18
  let rt25 := rt23
  let rt28 := rt27
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile_write_L2000_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt11 rt14 rt18 rt19 rt23 rt25 rt26 rt27 rt28 rt32 k_3 arg0 a2 a6 g9 m12 .null arg1 arg2 a15 callkw17 m20 .null call22 m29 .null call31 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt28 : Rt) (rt29 : Rt) (rt34 : Rt) (rt37 : Rt) (rt39 : Rt) (rt45 : Rt) (rt48 : Rt) (rt51 : Rt) (rt53 : Rt) (rt58 : Rt) (rt60 : Rt) (rt62 : Rt) (k_5 : Val) (g1 : Val) (arg2 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg1 : Val) (g11 : Val) (call13 : Val) (arg0 : Val) (a18 : Val) (a22 : Val) (arg3 : Val) (arg4 : Val) (g25 : Val) (call27 : Val) (a31 : Val) (sm32 : Val) (sself33 : Val) (sm35 : Val) (sself36 : Val) (call38 : Val) (m41 : Val) (callkw44 : Val) (sm46 : Val) (sself47 : Val) (sm49 : Val) (sself50 : Val) (call52 : Val) (m55 : Val) (call57 : Val) (call59 : Val) (call61 : Val) (kw43 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile_writestr_L2033_code k_5)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "ZipInfo" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "fp" (a18)) →
    (ConcreteTruthy (rt14) (a18) true) →
    (ConcreteAttrRead2 (rt14) (arg0) "_writing" (a22)) →
    (ConcreteTruthy (rt14) (a22) false) →
    ((arg3 : Val) = Val.none) →
    ((arg4 : Val) = Val.none) →
    (ConcreteGlobalRead (rt14) f "len" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [arg2])) ([]) (rt14) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrWrite (rt28) (rt29) (arg1) "file_size" (call27)) →
    (ConcreteAttrRead2 (rt29) (arg0) "_lock" (a31)) →
    (ConcreteExtLookupSpecial ext (a31) (specialName 1) (rt29) (rt34) (some (sm32, sself33))) →
    (ConcreteExtLookupSpecial ext (a31) (specialName 0) (rt34) (rt37) (some (sm35, sself36))) →
    (ConcreteExtCall2 ext (sm35) ((withSelf (sself36) [])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteMethodRead (rt39) (arg0) "open" (m41)) →
    (kwNames (k_5) (rt39) = .ok kw43 (rt39)) →
    (ConcreteExtCall2 ext (m41) ((withSelf (.null) [arg1, .str "w"])) (kw43) (rt39) (rt45) (callkw44)) →
    (rt45.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw44) (specialName 1) (rt45) (rt48) (some (sm46, sself47))) →
    (ConcreteExtLookupSpecial ext (callkw44) (specialName 0) (rt48) (rt51) (some (sm49, sself50))) →
    (ConcreteExtCall2 ext (sm49) ((withSelf (sself50) [])) ([]) (rt51) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt53) (call52) "write" (m55)) →
    (ConcreteExtCall2 ext (m55) ((withSelf (.null) [arg2])) ([]) (rt53) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm46) ((withSelf (sself47) [.none, .none, .none])) ([]) (rt58) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm32) ((withSelf (sself33) [.none, .none, .none])) ([]) (rt60) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 73) f none rt = .ok (.none) { rt62 with pyRecursionRemaining := (rt62).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt6 rt14 rt28 rt29 rt34 rt37 rt39 rt45 rt48 rt51 rt53 rt58 rt60 rt62 k_5 g1 arg2 g3 call5 g9 arg1 g11 call13 arg0 a18 a22 arg3 arg4 g25 call27 a31 sm32 sself33 sm35 sself36 call38 m41 callkw44 sm46 sself47 sm49 sself50 call52 m55 call57 call59 call61 kw43 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hlg_12 hlg_13 hcall_1 hp_17 htr_18 hp_19 hga_20 htr_21 hga_22 htr_23 hp_24 hp_25 hlg_26 hcall_2 hp_30 hsa_31 hga_32 hls_33 hls_34 hcall_3 hp_38 hgm_39 hp_40 hcall_4 hp_44 hls_45 hls_46 hcall_5 hp_50 hp_51 hgm_52 hcall_6 hp_56 hcall_7 hp_60 hcall_8 hp_64
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt24 := rt21
  let rt26 := rt24
  let rt30 := rt29
  let rt40 := rt39
  let rt54 := rt53
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_ZipFile_writestr_L2033_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt21 rt24 rt26 rt28 rt29 rt30 rt34 rt37 rt39 rt40 rt45 rt48 rt51 rt53 rt54 rt58 rt60 rt62 k_5 g1 arg2 g3 call5 g9 arg1 g11 call13 arg0 a18 a22 arg3 arg4 g25 call27 a31 sm32 sself33 sm35 sself36 call38 m41 .null callkw44 sm46 sself47 sm49 sself50 call52 m55 .null call57 call59 call61 kw43
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_33) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) hp_40 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_45) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_46) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_50 hp_51 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_56 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_60 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_64

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt9 : Rt) (rt15 : Rt) (rt21 : Rt) (rt27 : Rt) (rt33 : Rt) (rt39 : Rt) (rt45 : Rt) (rt50 : Rt) (rt63 : Rt) (rt66 : Rt) (rt69 : Rt) (rt71 : Rt) (rt76 : Rt) (rt78 : Rt) (k_2 : Val) (k_3 : Val) (k_8 : Val) (k_12 : Val) (k_24 : Val) (k_28 : Val) (k_29 : Val) (k_31 : Val) (k_32 : Val) (arg14 : Val) (mod2 : Val) (m5 : Val) (callkw8 : Val) (m11 : Val) (callkw14 : Val) (m17 : Val) (callkw20 : Val) (m23 : Val) (callkw26 : Val) (m29 : Val) (callkw32 : Val) (m35 : Val) (callkw38 : Val) (m41 : Val) (callkw44 : Val) (m47 : Val) (arg0 : Val) (call49 : Val) (a52 : Val) (a54 : Val) (a56 : Val) (a58 : Val) (g59 : Val) (callkw62 : Val) (sm64 : Val) (sself65 : Val) (sm67 : Val) (sself68 : Val) (call70 : Val) (m73 : Val) (call75 : Val) (call77 : Val) (kw7 : List String) (kw13 : List String) (kw19 : List String) (kw25 : List String) (kw31 : List String) (kw37 : List String) (kw43 : List String) (kw61 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_main_L2369_code k_2 k_3 k_8 k_12 k_24 k_28 k_29 k_31 k_32)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[14]? = some arg14) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg14)) } = rt1) →
    (14 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "argparse" (.none) (Val.int 0) (rt1) (rt3) (mod2)) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt3) (mod2) "ArgumentParser" (m5)) →
    (kwNames (k_2) (rt3) = .ok kw7 (rt3)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [.str "A simple command-line interface for zipfile module."])) (kw7) (rt3) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt9) (callkw8) "add_mutually_exclusive_group" (m11)) →
    (kwNames (k_3) (rt9) = .ok kw13 (rt9)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.bool true])) (kw13) (rt9) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt15) (callkw14) "add_argument" (m17)) →
    (kwNames (k_8) (rt15) = .ok kw19 (rt15)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [.str "-l", .str "--list", .str "<zipfile>", .str "Show listing of a zipfile"])) (kw19) (rt15) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (ConcreteMethodRead (rt21) (callkw14) "add_argument" (m23)) →
    (kwNames (k_12) (rt21) = .ok kw25 (rt21)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.str "-e", .str "--extract", Val.int 2, k_31, .str "Extract zipfile into target dir"])) (kw25) (rt21) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (callkw14) "add_argument" (m29)) →
    (kwNames (k_12) (rt27) = .ok kw31 (rt27)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [.str "-c", .str "--create", .str "+", k_32, .str "Create zipfile from sources"])) (kw31) (rt27) (rt33) (callkw32)) →
    (rt33.pendingExc = .null) →
    (ConcreteMethodRead (rt33) (callkw14) "add_argument" (m35)) →
    (kwNames (k_8) (rt33) = .ok kw37 (rt33)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [.str "-t", .str "--test", .str "<zipfile>", .str "Test if a zipfile is valid"])) (kw37) (rt33) (rt39) (callkw38)) →
    (rt39.pendingExc = .null) →
    (ConcreteMethodRead (rt39) (callkw8) "add_argument" (m41)) →
    (kwNames (k_8) (rt39) = .ok kw43 (rt39)) →
    (ConcreteExtCall2 ext (m41) ((withSelf (.null) [.str "--metadata-encoding", .str "<encoding>", .str "Specify encoding of member names for `-l`, `-e` and `-t`"])) (kw43) (rt39) (rt45) (callkw44)) →
    (rt45.pendingExc = .null) →
    (ConcreteMethodRead (rt45) (callkw8) "parse_args" (m47)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [arg0])) ([]) (rt45) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteAttrRead2 (rt50) (call49) "metadata_encoding" (a52)) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt50) (call49) "test" (a54)) →
    ((a54 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt50) (call49) "list" (a56)) →
    ((a56 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt50) (call49) "list" (a58)) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt50) f "ZipFile" (g59)) →
    (kwNames (k_24) (rt50) = .ok kw61 (rt50)) →
    (ConcreteExtCall2 ext (g59) ((withSelf (.null) [a58, .str "r", a52])) (kw61) (rt50) (rt63) (callkw62)) →
    (rt63.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw62) (specialName 1) (rt63) (rt66) (some (sm64, sself65))) →
    (ConcreteExtLookupSpecial ext (callkw62) (specialName 0) (rt66) (rt69) (some (sm67, sself68))) →
    (ConcreteExtCall2 ext (sm67) ((withSelf (sself68) [])) ([]) (rt69) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt71) (call70) "printdir" (m73)) →
    (ConcreteExtCall2 ext (m73) ((withSelf (.null) [])) ([]) (rt71) (rt76) (call75)) →
    (rt76.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm64) ((withSelf (sself65) [.none, .none, .none])) ([]) (rt76) (rt78) (call77)) →
    (rt78.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 108) f none rt = .ok (.none) { rt78 with pyRecursionRemaining := (rt78).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt1 rt3 rt9 rt15 rt21 rt27 rt33 rt39 rt45 rt50 rt63 rt66 rt69 rt71 rt76 rt78 k_2 k_3 k_8 k_12 k_24 k_28 k_29 k_31 k_32 arg14 mod2 m5 callkw8 m11 callkw14 m17 callkw20 m23 callkw26 m29 callkw32 m35 callkw38 m41 callkw44 m47 arg0 call49 a52 a54 a56 a58 g59 callkw62 sm64 sself65 sm67 sself68 call70 m73 call75 call77 kw7 kw13 kw19 kw25 kw31 kw37 kw43 kw61 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 him_4 hp_5 hp_6 hgm_7 hp_8 hcall_0 hp_12 hp_13 hgm_14 hp_15 hcall_1 hp_19 hp_20 hgm_21 hp_22 hcall_2 hp_26 hgm_27 hp_28 hcall_3 hp_32 hgm_33 hp_34 hcall_4 hp_38 hgm_39 hp_40 hcall_5 hp_44 hgm_45 hp_46 hcall_6 hp_50 hgm_51 hcall_7 hp_55 hp_56 hga_57 hp_58 hga_59 hp_60 hga_61 hp_62 hga_63 hp_64 hlg_65 hp_66 hcall_8 hp_70 hls_71 hls_72 hcall_9 hp_76 hp_77 hgm_78 hcall_10 hp_82 hcall_11 hp_86
  let rt4 := rt3
  let rt10 := rt9
  let rt16 := rt15
  let rt22 := rt21
  let rt28 := rt27
  let rt34 := rt33
  let rt40 := rt39
  let rt46 := rt45
  let rt51 := rt50
  let rt53 := rt51
  let rt55 := rt53
  let rt57 := rt55
  let rt60 := rt57
  let rt72 := rt71
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile___init___py_main_L2369_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt9 rt10 rt15 rt16 rt21 rt22 rt27 rt28 rt33 rt34 rt39 rt40 rt45 rt46 rt50 rt51 rt53 rt55 rt57 rt60 rt63 rt66 rt69 rt71 rt72 rt76 rt78 k_2 k_3 k_8 k_12 k_24 k_28 k_29 k_31 k_32 arg14 mod2 m5 .null callkw8 m11 .null callkw14 m17 .null callkw20 m23 .null callkw26 m29 .null callkw32 m35 .null callkw38 m41 .null callkw44 m47 .null arg0 call49 a52 a54 a56 a58 g59 callkw62 sm64 sself65 sm67 sself68 call70 m73 .null call75 call77 kw7 kw13 kw19 kw25 kw31 kw37 kw43 kw61
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) hp_22 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) hp_28 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) hp_34 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) hp_40 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) hp_46 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_50 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_55 hp_56 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_57) hp_58 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_59) hp_60 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_61) hp_62 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) hp_64 (concrete_loadGlobal_of_read _ _ _ _ hlg_65) hp_66 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_70 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_71) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_72) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_76 hp_77 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_78) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_82 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_86

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt19 : Rt) (rt25 : Rt) (rt27 : Rt) (k_0 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (g8 : Val) (g10 : Val) (arg0 : Val) (call12 : Val) (call14 : Val) (fn16 : Val) (call18 : Val) (g20 : Val) (g22 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_CompleteDirs__implied_dirs_L113_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "itertools" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "chain" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "from_iterable" (m6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "map" (g8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_parents" (g10)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [g10, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt15) = .ok fn16 rt17) →
    (ConcreteExtCall2 ext (fn16) ((withSelf (call14) [])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt19) f "_dedupe" (g20)) →
    (ConcreteGlobalRead (rt19) f "_difference" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [call18, arg0])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt13 rt15 rt17 rt19 rt25 rt27 k_0 g1 a4 m6 g8 g10 arg0 call12 call14 fn16 call18 g20 g22 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hlg_4 hlg_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hp_15 hcall_2 hp_19 hp_20 hlg_21 hlg_22 hcall_3 hp_26 hcall_4 hp_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  let rt11 := rt9
  let rt21 := rt19
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_CompleteDirs__implied_dirs_L113_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 k_0 g1 a4 m6 .null g8 g10 arg0 call12 call14 fn16 call18 g20 g22 call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (k_2 : Val) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_CompleteDirs_getinfo_L135_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "getinfo" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt6 rt8 rt12 k_2 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_CompleteDirs_getinfo_L135_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 k_2 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_FastLookup__name_set_prop_L193_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "_name_set" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_FastLookup__name_set_prop_L193_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_FastLookup__namelist_L186_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "namelist" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_FastLookup__namelist_L186_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_InitializedState___init___L90_code)) →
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
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_InitializedState___init___L90_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (rt20 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (call12 : Val) (arg0 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (cmp22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_Path__is_child_L389_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "posixpath" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "dirname" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "at" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "rstrip" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "/"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (arg0) "at" (a15)) →
    (ConcreteMethodRead (rt13) (a15) "rstrip" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [.str "/"])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteCompare 72 (call12) (call19) (cmp22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (cmp22) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt11 rt13 rt20 g1 a4 arg1 a6 m8 call10 call12 arg0 a15 m17 call19 cmp22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hgm_5 hcall_0 hp_9 hcall_1 hp_13 hga_14 hgm_15 hcall_2 hp_19 hcm_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt14 := rt13
  let rt16 := rt14
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_Path__is_child_L389_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt11 rt13 rt14 rt16 rt20 rt21 g1 a4 arg1 a6 m8 .null call10 call12 arg0 a15 m17 .null call19 cmp22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt21 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (res8 : Val) (a13 : Val) (m15 : Val) (a18 : Val) (arg2 : Val) (callkw20 : Val) (arg3 : Val) (arg4 : Val) (kw19 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_Path_open_L337_code k_2)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_dir" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (ConcreteBinOp2 (rt5) 26 (arg1) (Val.int 0) (res8)) →
    (5 < f.fast.size) →
    (ConcreteCompare 88 (res8) (.str "r") (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "root" (a13)) →
    (ConcreteMethodRead (rt5) (a13) "open" (m15)) →
    (ConcreteAttrRead2 (rt5) (arg0) "at" (a18)) →
    (kwNames (k_2) (rt5) = .ok kw19 (rt5)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [a18, res8, arg2])) (kw19) (rt5) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteContains (rt21) (arg1) (.str "b") true) →
    (ConcreteTruthy (rt21) (arg3) false) →
    (ConcreteTruthy (rt21) (arg4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (callkw20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt5 rt21 k_2 arg0 m2 call4 arg1 res8 a13 m15 a18 arg2 callkw20 arg3 arg4 kw19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 htr_10 hbo_11 hp_12 hcm_13 hga_14 hgm_15 hga_16 hp_17 hcall_1 hp_21 hp_22 hct_23 htr_24 htr_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  let rt17 := rt14
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_Path_open_L337_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt14 rt17 rt21 rt23 rt25 rt27 k_2 arg0 m2 .null call4 arg1 res8 a13 m15 .null a18 arg2 callkw20 arg3 arg4 kw19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 hp_22 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_23) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_Path_read_text_L380_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_extract_text_encoding" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py_Path_read_text_L380_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt18 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (a6 : Val) (cmp8 : Val) (res11 : Val) (g13 : Val) (a16 : Val) (arg0 : Val) (call17 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py__extract_text_encoding_L197_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "implementation" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "name" (a6)) →
    (ConcreteCompare 72 (a6) (.str "pypy") (cmp8)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (cmp8) false) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (Val.int 3) (cmp8) (res11)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g13)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g13) "text_encoding" (a16)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [arg0, res11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.ref (rt18).heap.size) { { rt18 with heap := (rt18).heap.push (.tuple ([call17, arg1, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ rt18 with heap := (rt18).heap.push (.tuple ([call17, arg1, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt18 k_1 g1 a4 a6 cmp8 res11 g13 a16 arg0 call17 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hga_5 hcm_6 hp_7 htr_8 hp_9 hbo_10 hp_11 hlg_12 hga_13 hcall_0 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path___init___py__extract_text_encoding_L197_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt10 rt12 rt14 rt15 rt18 k_1 g1 a4 a6 cmp8 res11 g13 a16 arg0 call17 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt15 : Rt) (arg1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path_glob_py_Translator___init___L22_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "set" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "set" (g7)) →
    (ConcreteGlobalRead (rt6) f "_default_seps" (g9)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [g9])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteCompare 58 (call5) (call11) (.bool true)) →
    (ConcreteAttrWrite (rt12) (rt15) (arg0) "seps" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt6 rt12 rt15 arg1 g3 call5 g7 g9 call11 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hcall_0 hp_7 hlg_8 hlg_9 hcall_1 hp_13 hcm_14 hsa_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipfile__path_glob_py_Translator___init___L22_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 arg1 g3 call5 g7 g9 call11 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__get_module_code_L816_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_get_module_path" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 k_2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__get_module_code_L816_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt19 : Rt) (k_1 : Val) (arg1 : Val) (sl1 : Val) (sl5 : Val) (arg0 : Val) (m8 : Val) (call10 : Val) (res12 : Val) (g14 : Val) (a17 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__get_pyc_source_L801_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (arg1) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl1)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (k_1) (sl1) true) →
    (ConcreteGetItem ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }).heap.push (.slice (.none) (.int (-1)) .none) }) (arg1) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }).heap.size) (sl5)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }).heap.push (.slice (.none) (.int (-1)) .none) }) (arg0) "_get_files" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }).heap.push (.slice (.none) (.int (-1)) .none) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteBinOp2 (rt11) 26 (call10) (sl5) (res12)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "_get_data" (g14)) →
    (ConcreteAttrRead2 (rt11) (arg0) "archive" (a17)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [a17, res12])) ([]) (rt11) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt11 rt19 k_1 arg1 sl1 sl5 arg0 m8 call10 res12 g14 a17 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgi_2 hct_3 hgi_4 hp_5 hgm_6 hcall_0 hp_10 hbo_11 hp_12 hlg_13 hga_14 hcall_1 hp_18
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt4 := rt2
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt7 := rt6
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__get_pyc_source_L801_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt15 rt16 rt19 k_1 arg1 sl1 sl5 arg0 m8 .null call10 res12 g14 a17 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt26 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (res5 : Val) (res7 : Val) (res9 : Val) (res11 : Val) (res13 : Val) (arg1 : Val) (res15 : Val) (res17 : Val) (res19 : Val) (res21 : Val) (res23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__parse_dostime_L769_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "mktime" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 9 (arg0) (Val.int 9) (res5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res5) (.int (1980)) (res7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 9 (arg0) (Val.int 5) (res9)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (res9) (Val.int 15) (res11)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg0) (Val.int 31) (res13)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 9 (arg1) (Val.int 11) (res15)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 9 (arg1) (Val.int 5) (res17)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (res17) (Val.int 63) (res19)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg1) (Val.int 31) (res21)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (res21) (Val.int 2) (res23)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res7, res11, res13, res15, res19, res23, .int (-1), .int (-1), .int (-1)] : List Val).toArray) }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt26 g1 a4 arg0 res5 res7 res9 res11 res13 arg1 res15 res17 res19 res21 res23 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hbo_4 hbo_5 hbo_6 hbo_7 hbo_8 hbo_9 hbo_10 hbo_11 hbo_12 hbo_13 hcall_0 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__parse_dostime_L769_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 g1 a4 arg0 res5 res7 res9 res11 res13 arg1 res15 res17 res19 res21 res23 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt17 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__zstd_decompress_L625_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_zstd_decompressor_class" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "memoryview" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) true) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt8 with heap := (rt8).heap.push (.list ([] : List Val).toArray) }) (call7) false) →
    (ConcreteMethodRead ({ rt8 with heap := (rt8).heap.push (.list ([] : List Val).toArray) }) (.bytes []) "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref (rt8).heap.size])) ([]) ({ rt8 with heap := (rt8).heap.push (.list ([] : List Val).toArray) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt4 rt8 rt17 g1 call3 g5 arg0 call7 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hcall_1 hp_11 hp_12 htr_13 hp_14 htr_15 hgm_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := { rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py__zstd_decompress_L625_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt17 g1 call3 g5 arg0 call7 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py_zipimporter___init___L62_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py_zipimporter___init___L62_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt22 : Rt) (g1 : Val) (arg1 : Val) (m6 : Val) (arg0 : Val) (a9 : Val) (g10 : Val) (res12 : Val) (call14 : Val) (m19 : Val) (call21 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py_zipimporter_get_data_L135_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "alt_path_sep" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) false) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "startswith" (m6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "archive" (a9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "path_sep" (g10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a9) (g10) (res12)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [res12])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) false) →
    (ConcreteMethodRead (rt15) (arg0) "_get_files" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp2 (rt22) 26 (call21) (arg1) (res23)) →
    (3 < f.fast.size) →
    ((res23 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.bytes []) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt15 rt22 g1 arg1 m6 arg0 a9 g10 res12 call14 m19 call21 res23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 htr_3 hp_4 hgm_5 hga_6 hlg_7 hbo_8 hcall_0 hp_12 htr_13 hgm_14 hcall_1 hp_18 hbo_19 hp_20 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  let rt11 := rt8
  let rt13 := rt11
  let rt17 := rt15
  let rt18 := rt17
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py_zipimporter_get_data_L135_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt11 rt13 rt15 rt17 rt18 rt22 rt24 g1 arg1 m6 .null arg0 a9 g10 res12 call14 m19 .null call21 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 hp_21

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (arg1 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py_zipimporter_get_resource_reader_L209_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "importlib.readers" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "ZipReader" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [arg0, arg1])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 mod1 impv3 arg0 arg1 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hcall_0 hp_9
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zipimport_py_zipimporter_get_resource_reader_L209_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 mod1 impv3 arg0 arg1 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (g3 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo___init___py___getattr___L26_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "TZPATH") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_tzpath" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "TZPATH" (a6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a6) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P f rt arg0 g3 a6 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hlg_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo___init___py___getattr___L26_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 g3 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt18 : Rt) (rt25 : Rt) (rt30 : Rt) (rt35 : Rt) (rt42 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (m11 : Val) (sl13 : Val) (res15 : Val) (call17 : Val) (res19 : Val) (m22 : Val) (call24 : Val) (m27 : Val) (call29 : Val) (m32 : Val) (call34 : Val) (m39 : Val) (call41 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__common_py_load_tzdata_L4_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "importlib" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "resources" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "split" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "/"])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt9) (.str ".") "join" (m11)) →
    (ConcreteGetItem ({ { rt9 with heap := (rt9).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) }).heap.push (.slice (.none) (.int (-1)) .none) }) (call8) (.ref ({ rt9 with heap := (rt9).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) }).heap.size) (sl13)) →
    (ConcreteBinOp2 ({ { rt9 with heap := (rt9).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) }).heap.push (.slice (.none) (.int (-1)) .none) }) 0 (.ref (rt9).heap.size) (sl13) (res15)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [res15])) ([]) ({ { rt9 with heap := (rt9).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) }).heap.push (.slice (.none) (.int (-1)) .none) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt18) 26 (call8) (.int (-1)) (res19)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt18) (impv3) "files" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [call17])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteMethodRead (rt25) (call24) "joinpath" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [res19])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt30) (call29) "is_dir" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteTruthy (rt35) (call34) false) →
    (ConcreteMethodRead (rt35) (call29) "open" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [.str "rb"])) ([]) (rt35) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (call41) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt2 rt4 rt9 rt18 rt25 rt30 rt35 rt42 k_1 mod1 impv3 arg0 m6 call8 m11 sl13 res15 call17 res19 m22 call24 m27 call29 m32 call34 m39 call41 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hgm_11 hgi_12 hbo_13 hcall_1 hp_17 hp_18 hbo_19 hp_20 hgm_21 hcall_2 hp_25 hgm_26 hcall_3 hp_30 hp_31 hgm_32 hcall_4 hp_36 htr_37 hgm_38 hcall_5 hp_42
  let rt5 := rt4
  let rt10 := rt9
  let rt14 := { { rt10 with heap := (rt10).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) } with heap := ({ rt10 with heap := (rt10).heap.push (.list ([.str "tzdata.zoneinfo"] : List Val).toArray) }).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt16 := rt14
  let rt20 := rt18
  let rt21 := rt20
  let rt26 := rt25
  let rt31 := rt30
  let rt37 := rt35
  let rt38 := rt37
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__common_py_load_tzdata_L4_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt14 rt16 rt18 rt20 rt21 rt25 rt26 rt30 rt31 rt35 rt37 rt38 rt42 k_1 mod1 impv3 arg0 m6 .null call8 m11 .null sl13 res15 call17 res19 m22 .null call24 m27 .null call29 m32 .null call34 m39 .null call41
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (k_0 : Val) (fn1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (res10 : Val) (res12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py__get_invalid_paths_message_L66_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (ConcreteExtCall2 ext (fn1) ((withSelf (arg0) [])) ([]) (rt2) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt4) (.str "\n    ") "join" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [call3])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 0 (.str "\n    ") (call8) (res10)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt9) 0 (.str "Paths should be absolute but found the following relative paths:") (res10) (res12)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (res12) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt2 rt4 rt9 k_0 fn1 arg0 call3 m6 call8 res10 res12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0 hp_5 hp_6 hp_7 hgm_8 hcall_1 hp_12 hbo_13 hp_14 hbo_15
  let rt5 := rt4
  let rt11 := rt9
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py__get_invalid_paths_message_L66_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 k_0 fn1 arg0 call3 m6 .null call8 res10 res12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt17 : Rt) (rt18 : Rt) (k_4 : Val) (arg0 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (arg1 : Val) (call12 : Val) (g14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py__reset_tzpath_L5_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    ((arg0 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "environ" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "get" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "PYTHONTZPATH", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call8 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt9) f "_parse_python_tzpath" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8, arg1])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "tuple" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [call12])) ([]) (rt13) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ((dictSetStr f.globals "TZPATH" (call16) : RM Unit) (rt17) = .ok () rt18) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt9 rt13 rt17 rt18 k_4 arg0 g1 a4 m6 call8 g10 arg1 call12 g14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hgm_6 hcall_0 hp_10 hp_11 hp_12 hlg_13 hcall_1 hp_17 hp_18 hlg_19 hcall_2 hp_23 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py__reset_tzpath_L5_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt18 k_4 arg0 g1 a4 m6 .null call8 g10 arg1 call12 g14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt46 : Rt) (rt48 : Rt) (rt53 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g12 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (g21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g31 : Val) (a34 : Val) (m36 : Val) (g38 : Val) (a41 : Val) (m43 : Val) (arg1 : Val) (call45 : Val) (call47 : Val) (m50 : Val) (call52 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py__validate_tzfile_path_L92_code)) →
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
    (ConcreteTruthy (rt9) (call8) false) →
    (ConcreteGlobalRead (rt9) f "os" (g12)) →
    (ConcreteAttrRead2 (rt9) (g12) "path" (a15)) →
    (ConcreteMethodRead (rt9) (a15) "normpath" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg0])) ([]) (rt9) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "len" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [call19])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "len" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [arg0])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteCompare 119 (call23) (call27) (.bool false)) →
    (ConcreteGlobalRead (rt28) f "os" (g31)) →
    (ConcreteAttrRead2 (rt28) (g31) "path" (a34)) →
    (ConcreteMethodRead (rt28) (a34) "normpath" (m36)) →
    (ConcreteGlobalRead (rt28) f "os" (g38)) →
    (ConcreteAttrRead2 (rt28) (g38) "path" (a41)) →
    (ConcreteMethodRead (rt28) (a41) "join" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [arg1, call19])) ([]) (rt28) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [call45])) ([]) (rt46) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt48) (call47) "startswith" (m50)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [arg1])) ([]) (rt48) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteTruthy (rt53) (call52) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt9 rt20 rt24 rt28 rt46 rt48 rt53 g1 a4 m6 arg0 call8 g12 a15 m17 call19 g21 call23 g25 call27 g31 a34 m36 g38 a41 m43 arg1 call45 call47 m50 call52 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 htr_9 hlg_10 hga_11 hgm_12 hcall_1 hp_16 hp_17 hlg_18 hcall_2 hp_22 hlg_23 hcall_3 hp_27 hcm_28 hlg_29 hga_30 hgm_31 hlg_32 hga_33 hgm_34 hcall_4 hp_38 hcall_5 hp_42 hp_43 hgm_44 hcall_6 hp_48 htr_49
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt20
  let rt26 := rt24
  let rt29 := rt28
  let rt32 := rt29
  let rt33 := rt32
  let rt35 := rt33
  let rt39 := rt35
  let rt40 := rt39
  let rt42 := rt40
  let rt49 := rt48
  let rt55 := rt53
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py__validate_tzfile_path_L92_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt16 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt33 rt35 rt39 rt40 rt42 rt46 rt48 rt49 rt53 rt55 g1 a4 m6 .null arg0 call8 g12 a15 m17 .null call19 g21 call23 g25 call27 g31 a34 m36 .null g38 a41 m43 .null arg1 call45 call47 m50 .null call52
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_49)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_6 : Val) (k_7 : Val) (k_10 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py_available_timezones_L118_code k_1 k_6 k_7 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "importlib" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt2 k_1 k_6 k_7 k_10 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__tzpath_py_available_timezones_L118_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_6 k_7 k_10 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt13 : Rt) (rt18 : Rt) (rt19 : Rt) (rt27 : Rt) (rt30 : Rt) (rt33 : Rt) (rt35 : Rt) (rt40 : Rt) (rt42 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (arg1 : Val) (m15 : Val) (call17 : Val) (a21 : Val) (g22 : Val) (a25 : Val) (call26 : Val) (sm28 : Val) (sself29 : Val) (sm31 : Val) (sself32 : Val) (call34 : Val) (m37 : Val) (call39 : Val) (call41 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__zoneinfo_py_ZoneInfo__new_instance_L66_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__new__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite (rt12) (rt13) (call11) "_key" (arg1)) →
    (ConcreteMethodRead (rt13) (call11) "_find_tzfile" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg1])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrWrite (rt18) (rt19) (call11) "_file_path" (call17)) →
    (ConcreteAttrRead2 (rt19) (call11) "_file_path" (a21)) →
    ((a21 : Val) = Val.none) →
    (ConcreteGlobalRead (rt19) f "_common" (g22)) →
    (ConcreteAttrRead2 (rt19) (g22) "load_tzdata" (a25)) →
    (ConcreteExtCall2 ext (a25) ((withSelf (.null) [arg1])) ([]) (rt19) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteExtLookupSpecial ext (call26) (specialName 1) (rt27) (rt30) (some (sm28, sself29))) →
    (ConcreteExtLookupSpecial ext (call26) (specialName 0) (rt30) (rt33) (some (sm31, sself32))) →
    (ConcreteExtCall2 ext (sm31) ((withSelf (sself32) [])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt35) (call11) "_load_file" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [call34])) ([]) (rt35) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm28) ((withSelf (sself29) [.none, .none, .none])) ([]) (rt40) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (call11) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt6 rt8 rt12 rt13 rt18 rt19 rt27 rt30 rt33 rt35 rt40 rt42 cf2 g3 dv5 arg0 sup7 sa9 call11 arg1 m15 call17 a21 g22 a25 call26 sm28 sself29 sm31 sself32 call34 m37 call39 call41 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13 hp_14 hsa_15 hgm_16 hcall_2 hp_20 hsa_21 hga_22 hp_23 hlg_24 hga_25 hcall_3 hp_29 hp_30 hls_31 hls_32 hcall_4 hp_36 hp_37 hgm_38 hcall_5 hp_42 hcall_6 hp_46
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt14 := rt13
  let rt20 := rt19
  let rt23 := rt20
  let rt24 := rt23
  let rt36 := rt35
  have hw := (PyLean.Bytecode.Wave22bx.w22bx_Lib_zoneinfo__zoneinfo_py_ZoneInfo__new_instance_L66_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt18 rt19 rt20 rt23 rt24 rt27 rt30 rt33 rt35 rt36 rt40 rt42 cf2 g3 dv5 arg0 sup7 sa9 call11 arg1 m15 .null call17 a21 g22 a25 call26 sm28 sself29 sm31 sself32 call34 m37 .null call39 call41 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_31) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 hp_37 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_46

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22by.w22by_Lib_zoneinfo__zoneinfo_py_ZoneInfo__find_tzfile_L226_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_tzpath" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "find_tzfile" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt6 g1 a4 arg1 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22by.w22by_Lib_zoneinfo__zoneinfo_py_ZoneInfo__find_tzfile_L226_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 g1 a4 arg1 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (m9 : Val) (arg1 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_BufferedRandom_peek_L1469_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "flush" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "BufferedReader" (g6)) →
    (ConcreteMethodRead (rt5) (g6) "peek" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg0, arg1])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 g6 m9 arg1 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hlg_7 hgm_8 hcall_1 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_BufferedRandom_peek_L1469_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 arg0 m2 .null call4 g6 m9 .null arg1 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_FileIO__dealloc_warn_L1643_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fd" (a2)) →
    (ConcreteCompare 188 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_FileIO__dealloc_warn_L1643_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt18 : Rt) (rt28 : Rt) (rt32 : Rt) (rt38 : Rt) (rt47 : Rt) (rt52 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (g19 : Val) (a22 : Val) (a24 : Val) (g25 : Val) (call27 : Val) (sl29 : Val) (call31 : Val) (g35 : Val) (call37 : Val) (res39 : Val) (m44 : Val) (call46 : Val) (m49 : Val) (call51 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_FileIO_readall_L1707_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_checkClosed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_checkReadable" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_stat_atopen" (a12)) →
    ((a12 : Val) = Val.none) →
    (ConcreteGlobalRead (rt10) f "DEFAULT_BUFFER_SIZE" (g13)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "bytearray" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [g13])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "os" (g19)) →
    (ConcreteAttrRead2 (rt18) (g19) "readinto" (a22)) →
    (ConcreteAttrRead2 (rt18) (arg0) "_fd" (a24)) →
    (ConcreteGlobalRead (rt18) f "memoryview" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [call17])) ([]) (rt18) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGetItem ({ rt28 with heap := (rt28).heap.push (.slice (Val.int 0) (.none) .none) }) (call27) (.ref (rt28).heap.size) (sl29)) →
    (ConcreteExtCall2 ext (a22) ((withSelf (.null) [a24, sl29])) ([]) ({ rt28 with heap := (rt28).heap.push (.slice (Val.int 0) (.none) .none) }) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt32) (call31) false) →
    (ConcreteGlobalRead (rt32) f "len" (g35)) →
    (ConcreteExtCall2 ext (g35) ((withSelf (.null) [call17])) ([]) (rt32) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteBinOp2 (rt38) 10 (call37) (Val.int 0) (res39)) →
    (ConcreteCompare 188 (res39) (Val.int 1) (.bool true)) →
    (ConcreteMethodRead (rt38) (call17) "resize" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [Val.int 0])) ([]) (rt38) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteMethodRead (rt47) (call17) "take_bytes" (m49)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [])) ([]) (rt47) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 57) f none rt = .ok (call51) { rt52 with pyRecursionRemaining := (rt52).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt5 rt10 rt18 rt28 rt32 rt38 rt47 rt52 arg0 m2 call4 m7 call9 a12 g13 g15 call17 g19 a22 a24 g25 call27 sl29 call31 g35 call37 res39 m44 call46 m49 call51 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hga_11 hp_12 hlg_13 hp_14 hlg_15 hcall_2 hp_19 hp_20 hp_21 hlg_22 hga_23 hga_24 hlg_25 hcall_3 hp_29 hgi_30 hcall_4 hp_34 hp_35 htr_36 hlg_37 hcall_5 hp_41 hbo_42 hcm_43 hgm_44 hcall_6 hp_48 hgm_49 hcall_7 hp_53
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt20 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt26 := rt23
  let rt30 := { rt28 with heap := (rt28).heap.push (.slice (Val.int 0) (.none) .none) }
  let rt34 := rt32
  let rt36 := rt34
  let rt40 := rt38
  let rt41 := rt40
  let rt43 := rt41
  let rt48 := rt47
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_FileIO_readall_L1707_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt14 rt16 rt18 rt20 rt21 rt23 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt41 rt43 rt47 rt48 rt52 arg0 m2 .null call4 m7 .null call9 a12 g13 g15 call17 g19 a22 a24 g25 call27 sl29 call31 g35 call37 res39 m44 .null call46 m49 .null call51
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_43) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_49) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_53

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt17 : Rt) (rt25 : Rt) (rt30 : Rt) (rt31 : Rt) (rt32 : Rt) (rt33 : Rt) (rt40 : Rt) (rt41 : Rt) (rt42 : Rt) (rt48 : Rt) (rt49 : Rt) (rt54 : Rt) (arg0 : Val) (m2 : Val) (arg4 : Val) (call4 : Val) (g6 : Val) (arg2 : Val) (call8 : Val) (g12 : Val) (g14 : Val) (call16 : Val) (g20 : Val) (a23 : Val) (call24 : Val) (a27 : Val) (arg3 : Val) (arg1 : Val) (a35 : Val) (m37 : Val) (call39 : Val) (g43 : Val) (a46 : Val) (call47 : Val) (m51 : Val) (arg5 : Val) (arg6 : Val) (call53 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper___init___L2090_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_newline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "text_encoding" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg2])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call8) (.str "locale") (.bool false)) →
    (ConcreteGlobalRead (rt9) f "isinstance" (g12)) →
    (ConcreteGlobalRead (rt9) f "str" (g14)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call8, g14])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    (ConcreteGlobalRead (rt17) f "codecs" (g20)) →
    (ConcreteAttrRead2 (rt17) (g20) "lookup" (a23)) →
    (ConcreteExtCall2 ext (a23) ((withSelf (.null) [call8])) ([]) (rt17) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrRead2 (rt25) (call24) "_is_text_encoding" (a27)) →
    (ConcreteTruthy (rt25) (a27) true) →
    ((arg3 : Val) = Val.none) →
    (3 < f.fast.size) →
    (ConcreteAttrWrite (rt25) (rt30) (arg0) "_buffer" (arg1)) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "_decoded_chars" (.str "")) →
    (ConcreteAttrWrite (rt31) (rt32) (arg0) "_decoded_chars_used" (Val.int 0)) →
    (ConcreteAttrWrite (rt32) (rt33) (arg0) "_snapshot" (.none)) →
    (ConcreteAttrRead2 (rt33) (arg0) "buffer" (a35)) →
    (ConcreteMethodRead (rt33) (a35) "seekable" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [])) ([]) (rt33) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteAttrWrite (rt40) (rt41) (arg0) "_seekable" (call39)) →
    (ConcreteAttrWrite (rt41) (rt42) (arg0) "_telling" (call39)) →
    (ConcreteGlobalRead (rt42) f "hasattr" (g43)) →
    (ConcreteAttrRead2 (rt42) (arg0) "buffer" (a46)) →
    (ConcreteExtCall2 ext (g43) ((withSelf (.null) [a46, .str "read1"])) ([]) (rt42) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteAttrWrite (rt48) (rt49) (arg0) "_has_read1" (call47)) →
    (ConcreteMethodRead (rt49) (arg0) "_configure" (m51)) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [call8, .str "strict", arg4, arg5, arg6])) ([]) (rt49) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 70) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt5 rt9 rt17 rt25 rt30 rt31 rt32 rt33 rt40 rt41 rt42 rt48 rt49 rt54 arg0 m2 arg4 call4 g6 arg2 call8 g12 g14 call16 g20 a23 call24 a27 arg3 arg1 a35 m37 call39 g43 a46 call47 m51 arg5 arg6 call53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hcall_0 hp_11 hlg_12 hcall_1 hp_16 hp_17 hcm_18 hlg_19 hlg_20 hcall_2 hp_24 htr_25 hlg_26 hga_27 hcall_3 hp_31 hga_32 htr_33 hp_34 hp_35 hsa_36 hsa_37 hsa_38 hsa_39 hga_40 hgm_41 hcall_4 hp_45 hsa_46 hsa_47 hlg_48 hga_49 hcall_5 hp_53 hsa_54 hgm_55 hcall_6 hp_59
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt13
  let rt19 := rt17
  let rt21 := rt19
  let rt22 := rt21
  let rt26 := rt25
  let rt29 := rt26
  let rt34 := rt33
  let rt36 := rt34
  let rt44 := rt42
  let rt45 := rt44
  let rt50 := rt49
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper___init___L2090_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt15 rt17 rt19 rt21 rt22 rt25 rt26 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt40 rt41 rt42 rt44 rt45 rt48 rt49 rt50 rt54 arg0 m2 .null arg4 call4 g6 arg2 call8 g12 g14 call16 g20 a23 call24 a27 arg3 arg1 a35 m37 .null call39 g43 a46 call47 m51 .null arg5 arg6 call53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) hp_34 hp_35 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_45 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_53 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_54) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_55) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_59

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt20 : Rt) (rt29 : Rt) (rt38 : Rt) (m2 : Val) (arg0 : Val) (a5 : Val) (a7 : Val) (a9 : Val) (a11 : Val) (call12 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (res21 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (res30 : Val) (m33 : Val) (a36 : Val) (call37 : Val) (res39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper___repr___L2164_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "<{}.{}") "format" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "__module__" (a7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a9) "__qualname__" (a11)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a7, a11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt13) (arg0) "name" (a15)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (.str " name={0!r}") "format" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [a15])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteBinOp2 (rt20) 13 (call12) (call19) (res21)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt20) (arg0) "mode" (a24)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt20) (.str " mode={0!r}") "format" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [a24])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteBinOp2 (rt29) 13 (res21) (call28) (res30)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt29) (.str " encoding={0!r}>") "format" (m33)) →
    (ConcreteAttrRead2 (rt29) (arg0) "encoding" (a36)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [a36])) ([]) (rt29) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteBinOp2 (rt38) 0 (res30) (call37) (res39)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (res39) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt13 rt20 rt29 rt38 m2 arg0 a5 a7 a9 a11 call12 a15 m17 call19 res21 a24 m26 call28 res30 m33 a36 call37 res39 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hga_3 hga_4 hga_5 hcall_0 hp_9 hp_10 hga_11 hp_12 hgm_13 hcall_1 hp_17 hbo_18 hp_19 hga_20 hp_21 hgm_22 hcall_2 hp_26 hbo_27 hp_28 hgm_29 hga_30 hcall_3 hp_34 hbo_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt20
  let rt23 := rt22
  let rt25 := rt23
  let rt31 := rt29
  let rt32 := rt31
  let rt35 := rt32
  let rt40 := rt38
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper___repr___L2164_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt13 rt14 rt16 rt20 rt22 rt23 rt25 rt29 rt31 rt32 rt35 rt38 rt40 m2 .null arg0 a5 a7 a9 a11 call12 a15 m17 .null call19 res21 a24 m26 .null call28 res30 m33 .null a36 call37 res39
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard180_bridge_count : Nat := 75
def shard180_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard180_bridge_thm : shard180_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-180"
    pyFile := "Lib/xmlrpc/server.py"
    pyFns := ["libBridgesExt_shard_180"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (66 ok, 9 err; 18 pure, 57 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt180.lean"
    status := .proven
    prop := ``shard180_bridge_spec
    thm := some ``shard180_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt180
