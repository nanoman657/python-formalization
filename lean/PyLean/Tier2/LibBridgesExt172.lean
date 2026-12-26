import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22be
import PyLean.Bytecode.Wave22bf
import PyLean.Bytecode.Wave22bg

/-!
PyLean.Tier2.LibBridgesExt172 — Auto-generated ConcreteBridgeExt2 Shards (Shard 172, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt172

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt22 : Rt) (rt24 : Rt) (rt29 : Rt) (rt35 : Rt) (rt38 : Rt) (rt41 : Rt) (rt43 : Rt) (rt54 : Rt) (rt60 : Rt) (rt65 : Rt) (rt67 : Rt) (rt72 : Rt) (k_13 : Val) (k_14 : Val) (k_18 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (m7 : Val) (call9 : Val) (arg2 : Val) (arg3 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (m20 : Val) (call23 : Val) (m26 : Val) (call28 : Val) (g30 : Val) (a33 : Val) (call34 : Val) (sm36 : Val) (sself37 : Val) (sm39 : Val) (sself40 : Val) (call42 : Val) (g46 : Val) (a49 : Val) (m51 : Val) (call53 : Val) (m56 : Val) (callkw59 : Val) (m62 : Val) (call64 : Val) (call66 : Val) (m69 : Val) (arg4 : Val) (arg5 : Val) (call71 : Val) (kw58 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_SMTP_send_message_L913_code k_13 k_14 k_18)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "ehlo_or_helo_if_needed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg1) "get_all" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "Resent-Date"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (6 < f.fast.size) →
    ((call9 : Val) = Val.none) →
    (7 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    ((arg3 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt10) f "copy" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "copy" (a14)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [arg1])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteDelItem (rt16) (rt17) (call15) (.str "Bcc")) →
    (ConcreteDelItem (rt17) (rt18) (call15) (.str "Resent-Bcc")) →
    (12 < f.fast.size) →
    (ConcreteMethodRead (rt18) (.str "") "join" (m20)) →
    (ConcreteExtListExtend ext (.ref (rt18).heap.size) (arg3) ({ rt18 with heap := (rt18).heap.push (.list ([arg2] : List Val).toArray) }) (rt22)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.ref (rt18).heap.size])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteMethodRead (rt24) (call23) "encode" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.str "ascii"])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteGlobalRead (rt29) f "io" (g30)) →
    (ConcreteAttrRead2 (rt29) (g30) "BytesIO" (a33)) →
    (ConcreteExtCall2 ext (a33) ((withSelf (.null) [])) ([]) (rt29) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call34) (specialName 1) (rt35) (rt38) (some (sm36, sself37))) →
    (ConcreteExtLookupSpecial ext (call34) (specialName 0) (rt38) (rt41) (some (sm39, sself40))) →
    (ConcreteExtCall2 ext (sm39) ((withSelf (sself40) [])) ([]) (rt41) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (13 < f.fast.size) →
    (ConcreteTruthy (rt43) (.bool false) false) →
    (ConcreteGlobalRead (rt43) f "email" (g46)) →
    (ConcreteAttrRead2 (rt43) (g46) "generator" (a49)) →
    (ConcreteMethodRead (rt43) (a49) "BytesGenerator" (m51)) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [call42])) ([]) (rt43) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (14 < f.fast.size) →
    (ConcreteMethodRead (rt54) (call53) "flatten" (m56)) →
    (kwNames (k_18) (rt54) = .ok kw58 (rt54)) →
    (ConcreteExtCall2 ext (m56) ((withSelf (.null) [call15, .str "\r\n"])) (kw58) (rt54) (rt60) (callkw59)) →
    (rt60.pendingExc = .null) →
    (ConcreteMethodRead (rt60) (call42) "getvalue" (m62)) →
    (ConcreteExtCall2 ext (m62) ((withSelf (.null) [])) ([]) (rt60) (rt65) (call64)) →
    (rt65.pendingExc = .null) →
    (15 < f.fast.size) →
    (ConcreteExtCall2 ext (sm36) ((withSelf (sself37) [.none, .none, .none])) ([]) (rt65) (rt67) (call66)) →
    (rt67.pendingExc = .null) →
    (ConcreteMethodRead (rt67) (arg0) "sendmail" (m69)) →
    (((call64 : Val) == Val.null) = false) →
    (ConcreteExtCall2 ext (m69) ((withSelf (.null) [arg2, arg3, call64, arg4, arg5])) ([]) (rt67) (rt72) (call71)) →
    (rt72.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 90) f none rt = .ok (call71) { rt72 with pyRecursionRemaining := (rt72).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt5 rt10 rt16 rt17 rt18 rt22 rt24 rt29 rt35 rt38 rt41 rt43 rt54 rt60 rt65 rt67 rt72 k_13 k_14 k_18 arg0 m2 call4 arg1 m7 call9 arg2 arg3 g11 a14 call15 m20 call23 m26 call28 g30 a33 call34 sm36 sself37 sm39 sself40 call42 g46 a49 m51 call53 m56 callkw59 m62 call64 call66 m69 arg4 arg5 call71 kw58 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hlg_21 hga_22 hcall_2 hp_26 hp_27 hdi_28 hdi_29 hp_30 hgm_31 hle_32 hcall_3 hp_36 hgm_37 hcall_4 hp_41 hlg_42 hga_43 hcall_5 hp_47 hls_48 hls_49 hcall_6 hp_53 hp_54 htr_55 hlg_56 hga_57 hgm_58 hcall_7 hp_62 hp_63 hgm_64 hp_65 hcall_8 hp_69 hgm_70 hcall_9 hp_74 hp_75 hcall_10 hp_79 hgm_80 hp_81 hcall_11 hp_85
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt13 := rt12
  let rt19 := rt18
  let rt25 := rt24
  let rt31 := rt29
  let rt32 := rt31
  let rt45 := rt43
  let rt47 := rt45
  let rt48 := rt47
  let rt50 := rt48
  let rt55 := rt54
  let rt61 := rt60
  let rt68 := rt67
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_SMTP_send_message_L913_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt13 rt16 rt17 rt18 rt19 rt22 rt24 rt25 rt29 rt31 rt32 rt35 rt38 rt41 rt43 rt45 rt47 rt48 rt50 rt54 rt55 rt60 rt61 rt65 rt67 rt68 rt72 k_13 k_14 k_18 arg0 m2 .null call4 arg1 m7 .null call9 arg2 arg3 g11 a14 call15 m20 .null call23 m26 .null call28 g30 a33 call34 sm36 sself37 sm39 sself40 call42 g46 a49 m51 .null call53 m56 .null callkw59 m62 .null call64 call66 m69 .null arg4 arg5 call71 kw58
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27 (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_28) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_29) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41 (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_47 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_48) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_49) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_53 hp_54 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_55) (concrete_loadGlobal_of_read _ _ _ _ hlg_56) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_57) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_58) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_62 hp_63 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_64) hp_65 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_69 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_70) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_74 hp_75 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_79 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_80) hp_81 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_85

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt20 : Rt) (rt29 : Rt) (rt34 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (res8 : Val) (call10 : Val) (g12 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (g21 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_prompt_L1105_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "stdout" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "write" (m6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg0) (.str ": ") (res8)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [res8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteGlobalRead (rt11) f "sys" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "stdout" (a15)) →
    (ConcreteMethodRead (rt11) (a15) "flush" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "sys" (g21)) →
    (ConcreteAttrRead2 (rt20) (g21) "stdin" (a24)) →
    (ConcreteMethodRead (rt20) (a24) "readline" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (call28) "strip" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt11 rt20 rt29 rt34 g1 a4 m6 arg0 res8 call10 g12 a15 m17 call19 g21 a24 m26 call28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hbo_4 hcall_0 hp_8 hlg_9 hga_10 hgm_11 hcall_1 hp_15 hlg_16 hga_17 hgm_18 hcall_2 hp_22 hgm_23 hcall_3 hp_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt20
  let rt23 := rt22
  let rt25 := rt23
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_prompt_L1105_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt16 rt20 rt22 rt23 rt25 rt29 rt30 rt34 g1 a4 m6 .null arg0 res8 call10 g12 a15 m17 .null call19 g21 a24 m26 .null call28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_SocketIO___init___L713_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (k_4) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_4 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_SocketIO___init___L713_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py__fallback_socketpair_L613_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "AF_INET" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py__fallback_socketpair_L613_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt27 : Rt) (rt32 : Rt) (k_10 : Val) (arg3 : Val) (arg4 : Val) (g5 : Val) (arg1 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (a14 : Val) (g19 : Val) (m24 : Val) (arg0 : Val) (call26 : Val) (arg2 : Val) (m29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_create_server_L910_code k_10)) →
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
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SOCK_STREAM" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "os" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "name" (a14)) →
    (ConcreteContains (rt10) (k_10) (a14) true) →
    (ConcreteTruthy (rt10) (arg3) false) →
    (ConcreteGlobalRead (rt10) f "has_ipv6" (g19)) →
    (ConcreteTruthy (rt10) (g19) false) →
    (ConcreteMethodRead (rt10) (call9) "bind" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [arg0])) ([]) (rt10) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ((arg2 : Val) = Val.none) →
    (ConcreteMethodRead (rt27) (call9) "listen" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [])) ([]) (rt27) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (call9) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt10 rt27 rt32 k_10 arg3 arg4 g5 arg1 g7 call9 g11 a14 g19 m24 arg0 call26 arg2 m29 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 htr_5 htr_6 hlg_7 hlg_8 hcall_0 hp_12 hp_13 hlg_14 hga_15 hct_16 htr_17 hlg_18 htr_19 hgm_20 hcall_1 hp_24 hp_25 hgm_26 hcall_2 hp_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt23 := rt22
  let rt28 := rt27
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_create_server_L910_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt23 rt27 rt28 rt32 k_10 arg3 arg4 g5 arg1 g7 call9 g11 a14 g19 m24 .null arg0 call26 arg2 m29 .null call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_getfqdn_L812_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "strip" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_getfqdn_L812_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_recv_fds_L579_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "array" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_recv_fds_L579_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt19 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a6 : Val) (a8 : Val) (a10 : Val) (a12 : Val) (m16 : Val) (call18 : Val) (a21 : Val) (a23 : Val) (a25 : Val) (res26 : Val) (res30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket___repr___L248_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "_closed", .bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "__class__" (a6)) →
    (ConcreteAttrRead2 (rt4) (a6) "__module__" (a8)) →
    (ConcreteAttrRead2 (rt4) (arg0) "__class__" (a10)) →
    (ConcreteAttrRead2 (rt4) (a10) "__qualname__" (a12)) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteMethodRead (rt4) (arg0) "fileno" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt4) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg0) "family" (a21)) →
    (ConcreteAttrRead2 (rt19) (arg0) "type" (a23)) →
    (ConcreteAttrRead2 (rt19) (arg0) "proto" (a25)) →
    (ConcreteBinOp2 ({ rt19 with heap := (rt19).heap.push (.tuple ([a8, a12, .str "", call18, a21, a23, a25] : List Val).toArray) }) 6 (.str "<%s.%s%s fd=%i, family=%s, type=%s, proto=%i") (.ref (rt19).heap.size) (res26)) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt19 with heap := (rt19).heap.push (.tuple ([a8, a12, .str "", call18, a21, a23, a25] : List Val).toArray) }) (call3) true) →
    (ConcreteBinOp2 ({ rt19 with heap := (rt19).heap.push (.tuple ([a8, a12, .str "", call18, a21, a23, a25] : List Val).toArray) }) 13 (res26) (.str ">") (res30)) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (res30) { { rt19 with heap := (rt19).heap.push (.tuple ([a8, a12, .str "", call18, a21, a23, a25] : List Val).toArray) } with pyRecursionRemaining := ({ rt19 with heap := (rt19).heap.push (.tuple ([a8, a12, .str "", call18, a21, a23, a25] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt4 rt19 g1 arg0 call3 a6 a8 a10 a12 m16 call18 a21 a23 a25 res26 res30 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hga_7 hga_8 hga_9 hga_10 htr_11 hgm_12 hcall_1 hp_16 hga_17 hga_18 hga_19 hbo_20 hp_21 htr_22 hbo_23 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  let rt15 := rt14
  let rt20 := rt19
  let rt22 := rt20
  let rt24 := rt22
  let rt27 := { rt24 with heap := (rt24).heap.push (.tuple ([a8, a12, .str "", call18, a21, a23, a25] : List Val).toArray) }
  let rt29 := rt27
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket___repr___L248_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt14 rt15 rt19 rt20 rt22 rt24 rt27 rt29 rt31 g1 arg0 call3 a6 a8 a10 a12 m16 .null call18 a21 a23 a25 res26 res30
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) hp_24

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket__decref_socketios_L506_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_io_refs" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_closed" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P f rt arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket__decref_socketios_L506_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt8 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket__sendfile_use_send_L434_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_check_sendfile_params" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket__sendfile_use_send_L434_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val) (a3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket_close_L516_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_closed" (.bool true)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_io_refs" (a3)) →
    (ConcreteCompare 58 (a3) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt1 arg0 a3 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hga_2 hcm_3
  let rt2 := rt1
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket_close_L516_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 arg0 a3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket_makefile_L308_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_7 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socket_makefile_L308_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socketpair_L672_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((arg0 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_socket" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socket_py_socketpair_L672_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt16 : Rt) (rt19 : Rt) (rt21 : Rt) (rt30 : Rt) (rt35 : Rt) (rt42 : Rt) (rt44 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (g10 : Val) (call12 : Val) (sm14 : Val) (sself15 : Val) (sm17 : Val) (sself18 : Val) (call20 : Val) (m23 : Val) (g25 : Val) (a28 : Val) (call29 : Val) (m32 : Val) (call34 : Val) (m39 : Val) (call41 : Val) (call43 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py_BaseServer_handle_request_L273_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "socket" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "gettimeout" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    ((call6 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt7) (arg0) "timeout" (a9)) →
    (1 < f.fast.size) →
    ((a9 : Val) = Val.none) →
    (ConcreteGlobalRead (rt7) f "_ServerSelector" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call12) (specialName 1) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtLookupSpecial ext (call12) (specialName 0) (rt16) (rt19) (some (sm17, sself18))) →
    (ConcreteExtCall2 ext (sm17) ((withSelf (sself18) [])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt21) (call20) "register" (m23)) →
    (ConcreteGlobalRead (rt21) f "selectors" (g25)) →
    (ConcreteAttrRead2 (rt21) (g25) "EVENT_READ" (a28)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg0, a28])) ([]) (rt21) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (call20) "select" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [a9])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteTruthy (rt35) (call34) true) →
    (ConcreteMethodRead (rt35) (arg0) "_handle_request_noblock" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [])) ([]) (rt35) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [.none, .none, .none])) ([]) (rt42) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (call41) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt7 rt13 rt16 rt19 rt21 rt30 rt35 rt42 rt44 arg0 a2 m4 call6 a9 g10 call12 sm14 sself15 sm17 sself18 call20 m23 g25 a28 call29 m32 call34 m39 call41 call43 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hp_8 hga_9 hp_10 hp_11 hlg_12 hcall_1 hp_16 hls_17 hls_18 hcall_2 hp_22 hp_23 hgm_24 hlg_25 hga_26 hcall_3 hp_30 hgm_31 hcall_4 hp_35 htr_36 hgm_37 hcall_5 hp_41 hcall_6 hp_45
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  let rt22 := rt21
  let rt26 := rt22
  let rt27 := rt26
  let rt31 := rt30
  let rt37 := rt35
  let rt38 := rt37
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py_BaseServer_handle_request_L273_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt13 rt16 rt19 rt21 rt22 rt26 rt27 rt30 rt31 rt35 rt37 rt38 rt42 rt44 arg0 a2 m4 .null call6 a9 g10 call12 sm14 sself15 sm17 sself18 call20 m23 .null g25 a28 call29 m32 .null call34 m39 .null call41 call43
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_45

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt20 : Rt) (k_0 : Val) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (m14 : Val) (a17 : Val) (callkw19 : Val) (kw18 : List String) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py_ForkingMixIn_server_close_L637_code k_0)) →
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
    (ConcreteAttrRead2 (rt8) (sup7) "server_close" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (arg0) "collect_children" (m14)) →
    (ConcreteAttrRead2 (rt12) (arg0) "block_on_close" (a17)) →
    (kwNames (k_0) (rt12) = .ok kw18 (rt12)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [a17])) (kw18) (rt12) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 rt8 rt12 rt20 k_0 cf2 g3 dv5 arg0 sup7 sa9 call11 m14 a17 callkw19 kw18 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hgm_13 hga_14 hp_15 hcall_2 hp_19
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py_ForkingMixIn_server_close_L637_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt20 k_0 cf2 g3 dv5 arg0 sup7 sa9 call11 m14 .null a17 callkw19 kw18 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt18 : Rt) (rt19 : Rt) (rt29 : Rt) (rt30 : Rt) (arg0 : Val) (a2 : Val) (a5 : Val) (a7 : Val) (a11 : Val) (m13 : Val) (a16 : Val) (call17 : Val) (a21 : Val) (g24 : Val) (a27 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py_StreamRequestHandler_setup_L806_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "request" (a2)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "connection" (a2)) →
    (ConcreteAttrRead2 (rt3) (arg0) "timeout" (a5)) →
    ((a5 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt3) (arg0) "disable_nagle_algorithm" (a7)) →
    (ConcreteTruthy (rt3) (a7) false) →
    (ConcreteAttrRead2 (rt3) (arg0) "connection" (a11)) →
    (ConcreteMethodRead (rt3) (a11) "makefile" (m13)) →
    (ConcreteAttrRead2 (rt3) (arg0) "rbufsize" (a16)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.str "rb", a16])) ([]) (rt3) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "rfile" (call17)) →
    (ConcreteAttrRead2 (rt19) (arg0) "wbufsize" (a21)) →
    (ConcreteCompare 88 (a21) (Val.int 0) (.bool true)) →
    (ConcreteGlobalRead (rt19) f "_SocketWriter" (g24)) →
    (ConcreteAttrRead2 (rt19) (arg0) "connection" (a27)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [a27])) ([]) (rt19) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "wfile" (call28)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt3 rt18 rt19 rt29 rt30 arg0 a2 a5 a7 a11 m13 a16 call17 a21 g24 a27 call28 h0 hc hip hst hown hrec hexc hp_0 hga_1 hsa_2 hga_3 hp_4 hga_5 htr_6 hga_7 hgm_8 hga_9 hcall_0 hp_13 hsa_14 hga_15 hcm_16 hlg_17 hga_18 hcall_1 hp_22 hsa_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  let rt6 := rt4
  let rt9 := rt6
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt20 := rt19
  let rt22 := rt20
  let rt25 := rt22
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py_StreamRequestHandler_setup_L806_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt9 rt10 rt12 rt15 rt18 rt19 rt20 rt22 rt25 rt26 rt29 rt30 arg0 a2 a5 a7 a11 m13 .null a16 call17 a21 g24 a27 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py___getattr___L863_code k_1 k_2 k_6)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "0.4") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_socketserver_py___getattr___L863_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (k_3 : Val) (k_5 : Val) (k_6 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) (k_13 : Val) (arg8 : Val) (arg2 : Val) (g4 : Val) (res6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_sqlite3__completer_py__complete_L14_code k_3 k_5 k_6 k_9 k_10 k_11 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg8)) } = rt1) →
    (8 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt1) f "_completion_matches" (g4)) →
    (ConcreteBinOp2 (rt1) 26 (g4) (arg2) (res6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (res6) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt1 k_3 k_5 k_6 k_9 k_10 k_11 k_13 arg8 arg2 g4 res6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hlg_5 hbo_6
  let rt2 := rt1
  let rt5 := rt2
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_sqlite3__completer_py__complete_L14_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt5 rt7 k_3 k_5 k_6 k_9 k_10 k_11 k_13 arg8 arg2 g4 res6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt10 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt16 : Rt) (rt17 : Rt) (rt19 : Rt) (rt20 : Rt) (rt28 : Rt) (rt36 : Rt) (rt40 : Rt) (rt44 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (arg4 : Val) (arg5 : Val) (mod3 : Val) (impv5 : Val) (fn9 : Val) (fn12 : Val) (fn15 : Val) (fn18 : Val) (g21 : Val) (g23 : Val) (a26 : Val) (call27 : Val) (g29 : Val) (g31 : Val) (a34 : Val) (call35 : Val) (g37 : Val) (call39 : Val) (g41 : Val) (call43 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_sqlite3_dbapi2_py_register_adapters_and_converters_L54_code k_1 k_3 k_4 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) (rt2) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "warn" (rt4) (rt6) (impv5)) →
    (cellSet (Val.ref (rt1).heap.size) (impv5) (rt6) = .ok () rt7) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.str "The default {what} is deprecated as of Python 3.12; see the sqlite3 documentation for suggested replacement recipes") (rt7) = .ok () rt8) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt8 with heap := (rt8).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn9 rt10) →
    ((setFuncAttrBody 8 (.ref (rt8).heap.size) (fn9) : RM Unit) (rt10) = .ok () rt11) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_4) : RM Val) ({ rt11 with heap := (rt11).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn12 rt13) →
    ((setFuncAttrBody 8 (.ref (rt11).heap.size) (fn12) : RM Unit) (rt13) = .ok () rt14) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_5) : RM Val) ({ rt14 with heap := (rt14).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn15 rt16) →
    ((setFuncAttrBody 8 (.ref (rt14).heap.size) (fn15) : RM Unit) (rt16) = .ok () rt17) →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_6) : RM Val) ({ rt17 with heap := (rt17).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn18 rt19) →
    ((setFuncAttrBody 8 (.ref (rt17).heap.size) (fn18) : RM Unit) (rt19) = .ok () rt20) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "register_adapter" (g21)) →
    (ConcreteGlobalRead (rt20) f "datetime" (g23)) →
    (ConcreteAttrRead2 (rt20) (g23) "date" (a26)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [a26, fn9])) ([]) (rt20) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "register_adapter" (g29)) →
    (ConcreteGlobalRead (rt28) f "datetime" (g31)) →
    (ConcreteAttrRead2 (rt28) (g31) "datetime" (a34)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [a34, fn12])) ([]) (rt28) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteGlobalRead (rt36) f "register_converter" (g37)) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [.str "date", fn15])) ([]) (rt36) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteGlobalRead (rt40) f "register_converter" (g41)) →
    (ConcreteExtCall2 ext (g41) ((withSelf (.null) [.str "timestamp", fn18])) ([]) (rt40) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 64) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt1 rt2 rt4 rt6 rt7 rt8 rt10 rt11 rt13 rt14 rt16 rt17 rt19 rt20 rt28 rt36 rt40 rt44 k_1 k_3 k_4 k_5 k_6 arg4 arg5 mod3 impv5 fn9 fn12 fn15 fn18 g21 g23 a26 call27 g29 g31 a34 call35 g37 call39 g41 call43 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 him_6 hlz_7 hif_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hlg_23 hlg_24 hga_25 hcall_0 hp_29 hlg_30 hlg_31 hga_32 hcall_1 hp_36 hlg_37 hcall_2 hp_41 hlg_42 hcall_3 hp_46
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  let rt30 := rt28
  let rt32 := rt30
  let rt33 := rt32
  let rt38 := rt36
  let rt42 := rt40
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_sqlite3_dbapi2_py_register_adapters_and_converters_L54_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt7 rt8 rt10 rt11 rt13 rt14 rt16 rt17 rt19 rt20 rt22 rt24 rt25 rt28 rt30 rt32 rt33 rt36 rt38 rt40 rt42 rt44 k_1 k_3 k_4 k_5 k_6 arg4 arg5 mod3 impv5 fn9 fn12 fn15 fn18 g21 g23 a26 call27 g29 g31 a34 call35 g37 call39 g41 call43
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_6 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_7) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_8) hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_41 (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_46

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt5 : Rt) (rt13 : Rt) (rt20 : Rt) (k_3 : Val) (cf2 : Val) (arg1 : Val) (dv4 : Val) (g6 : Val) (g8 : Val) (g10 : Val) (sup12 : Val) (sa14 : Val) (m17 : Val) (arg0 : Val) (call19 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext__msg_callback_L634_code k_3)) →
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
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt3) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv4 rt5) →
    ((dv4 : Val) ≠ Val.null) →
    ((dv4 : Val) = Val.none) →
    (ConcreteGlobalRead (rt5) f "super" (g6)) →
    (ConcreteGlobalRead (rt5) f "SSLContext" (g8)) →
    (ConcreteGlobalRead (rt5) f "SSLContext" (g10)) →
    (ConcreteExtCall2 ext (g6) ([g8, g10]) ([]) (rt5) (rt13) (sup12)) →
    (ConcreteAttrRead2 (rt13) (sup12) "_msg_callback" (sa14)) →
    (ConcreteMethodRead (rt13) (sa14) "__set__" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg0, .none])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt3 rt5 rt13 rt20 k_3 cf2 arg1 dv4 g6 g8 g10 sup12 sa14 m17 arg0 call19 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hlg_11 hlg_12 hcall_0 hga_14 hgm_15 hcall_1 hp_19
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext__msg_callback_L634_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt20 k_3 cf2 arg1 dv4 g6 g8 g10 sup12 sa14 m17 .null arg0 call19 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt19 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (a12 : Val) (arg0 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_load_default_certs_L542_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ASN1Object" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "sys" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "platform" (a12)) →
    (ConcreteCompare 88 (a12) (.str "win32") (.bool false)) →
    (ConcreteMethodRead (rt6) (arg0) "set_default_verify_paths" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt6) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt6 rt19 g1 arg1 g3 call5 g9 a12 arg0 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hcm_11 hgm_12 hcall_1 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_load_default_certs_L542_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt15 rt19 g1 arg1 g3 call5 g9 a12 arg0 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt17 : Rt) (cf2 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (sup9 : Val) (sa11 : Val) (m14 : Val) (arg0 : Val) (arg1 : Val) (call16 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_maximum_version_L566_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g7)) →
    (ConcreteExtCall2 ext (g3) ([g5, g7]) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (sup9)) →
    (ConcreteAttrRead2 (rt10) (sup9) "maximum_version" (sa11)) →
    (ConcreteMethodRead (rt10) (sa11) "__set__" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg0, arg1])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt10 rt17 cf2 g3 g5 g7 sup9 sa11 m14 arg0 arg1 call16 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hlg_7 hcall_0 hga_9 hgm_10 hcall_1 hp_14
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_maximum_version_L566_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt17 cf2 g3 g5 g7 sup9 sa11 m14 .null arg0 arg1 call16 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (rt23 : Rt) (cf2 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (sup15 : Val) (sa17 : Val) (m20 : Val) (arg0 : Val) (call22 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_minimum_version_L556_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "TLSVersion" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "SSLv3" (a6)) →
    (ConcreteCompare 88 (arg1) (a6) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g13)) →
    (ConcreteExtCall2 ext (g9) ([g11, g13]) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (sup15)) →
    (ConcreteAttrRead2 (rt16) (sup15) "minimum_version" (sa17)) →
    (ConcreteMethodRead (rt16) (sa17) "__set__" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [arg0, arg1])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt16 rt23 cf2 arg1 g3 a6 g9 g11 g13 sup15 sa17 m20 arg0 call22 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hcm_7 hlg_8 hlg_9 hlg_10 hcall_0 hga_12 hgm_13 hcall_1 hp_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_minimum_version_L556_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt5 rt7 rt10 rt12 rt14 rt16 rt18 rt19 rt23 cf2 arg1 g3 a6 g9 g11 g13 sup15 sa17 m20 .null arg0 call22 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt17 : Rt) (cf2 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (sup9 : Val) (sa11 : Val) (m14 : Val) (arg0 : Val) (arg1 : Val) (call16 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_verify_flags_L680_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g7)) →
    (ConcreteExtCall2 ext (g3) ([g5, g7]) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (sup9)) →
    (ConcreteAttrRead2 (rt10) (sup9) "verify_flags" (sa11)) →
    (ConcreteMethodRead (rt10) (sa11) "__set__" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg0, arg1])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt10 rt17 cf2 g3 g5 g7 sup9 sa11 m14 arg0 arg1 call16 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hlg_7 hcall_0 hga_9 hgm_10 hcall_1 hp_14
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_verify_flags_L680_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt17 cf2 g3 g5 g7 sup9 sa11 m14 .null arg0 arg1 call16 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt17 : Rt) (cf2 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (sup9 : Val) (sa11 : Val) (m14 : Val) (arg0 : Val) (arg1 : Val) (call16 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_verify_mode_L692_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SSLContext" (g7)) →
    (ConcreteExtCall2 ext (g3) ([g5, g7]) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (sup9)) →
    (ConcreteAttrRead2 (rt10) (sup9) "verify_mode" (sa11)) →
    (ConcreteMethodRead (rt10) (sa11) "__set__" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg0, arg1])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt10 rt17 cf2 g3 g5 g7 sup9 sa11 m14 arg0 arg1 call16 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hlg_7 hcall_0 hga_9 hgm_10 hcall_1 hp_14
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLContext_verify_mode_L692_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt17 cf2 g3 g5 g7 sup9 sa11 m14 .null arg0 arg1 call16 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (k_2 : Val) (k_5 : Val) (k_8 : Val) (cf2 : Val) (arg1 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLSocket__create_L1025_code k_1 k_2 k_5 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (18 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg1) "getsockopt" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt4 k_1 k_2 k_5 k_8 cf2 arg1 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLSocket__create_L1025_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 k_2 k_5 k_8 cf2 arg1 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (cf2 : Val) (arg0 : Val) (g4 : Val) (dv6 : Val) (sup8 : Val) (sa10 : Val) (call12 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLSocket__real_close_L1423_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_sslobj" (.none)) →
    (ConcreteGlobalRead (rt3) f "super" (g4)) →
    (cellGet (cf2) (rt3) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g4) ((if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else [])) ([]) (rt7) (rt9) (sup8)) →
    (ConcreteAttrRead2 (rt9) (sup8) "_real_close" (sa10)) →
    (ConcreteExtCall2 ext (sa10) ((withSelf (.null) [])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt3 rt7 rt9 rt13 cf2 arg0 g4 dv6 sup8 sa10 call12 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_SSLSocket__real_close_L1423_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt9 rt11 rt13 cf2 arg0 g4 dv6 sup8 sa10 call12 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py__ASN1Object___new___L413_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py__ASN1Object___new___L413_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py__ASN1Object_fromname_L423_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py__ASN1Object_fromname_L423_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt26 : Rt) (rt41 : Rt) (rt48 : Rt) (rt52 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (a12 : Val) (g15 : Val) (a18 : Val) (g21 : Val) (g23 : Val) (call25 : Val) (a28 : Val) (g29 : Val) (a32 : Val) (g33 : Val) (a36 : Val) (res37 : Val) (res39 : Val) (arg1 : Val) (m45 : Val) (arg2 : Val) (arg3 : Val) (call47 : Val) (g49 : Val) (call51 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_create_default_context_L696_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ASN1Object" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "Purpose" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "SERVER_AUTH" (a12)) →
    (ConcreteCompare 88 (arg0) (a12) (.bool false)) →
    (ConcreteGlobalRead (rt6) f "Purpose" (g15)) →
    (ConcreteAttrRead2 (rt6) (g15) "CLIENT_AUTH" (a18)) →
    (ConcreteCompare 88 (arg0) (a18) (.bool true)) →
    (ConcreteGlobalRead (rt6) f "SSLContext" (g21)) →
    (ConcreteGlobalRead (rt6) f "PROTOCOL_TLS_SERVER" (g23)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [g23])) ([]) (rt6) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt26) (call25) "verify_flags" (a28)) →
    (ConcreteGlobalRead (rt26) f "_ssl" (g29)) →
    (ConcreteAttrRead2 (rt26) (g29) "VERIFY_X509_PARTIAL_CHAIN" (a32)) →
    (ConcreteGlobalRead (rt26) f "_ssl" (g33)) →
    (ConcreteAttrRead2 (rt26) (g33) "VERIFY_X509_STRICT" (a36)) →
    (ConcreteBinOp2 (rt26) 7 (a32) (a36) (res37)) →
    (ConcreteBinOp2 (rt26) 20 (a28) (res37) (res39)) →
    (ConcreteAttrWrite (rt26) (rt41) (call25) "verify_flags" (res39)) →
    (ConcreteTruthy (rt41) (arg1) true) →
    (ConcreteMethodRead (rt41) (call25) "load_verify_locations" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt41) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteGlobalRead (rt48) f "hasattr" (g49)) →
    (ConcreteExtCall2 ext (g49) ((withSelf (.null) [call25, .str "keylog_filename"])) ([]) (rt48) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteTruthy (rt52) (call51) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (call25) { rt52 with pyRecursionRemaining := (rt52).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt6 rt26 rt41 rt48 rt52 g1 arg0 g3 call5 g9 a12 g15 a18 g21 g23 call25 a28 g29 a32 g33 a36 res37 res39 arg1 m45 arg2 arg3 call47 g49 call51 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hlg_11 hga_12 hcm_13 hlg_14 hga_15 hcm_16 hlg_17 hlg_18 hcall_1 hp_22 hp_23 hga_24 hlg_25 hga_26 hlg_27 hga_28 hbo_29 hbo_30 hsa_31 htr_32 hgm_33 hcall_2 hp_37 hlg_38 hcall_3 hp_42 htr_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt24 := rt22
  let rt27 := rt26
  let rt30 := rt27
  let rt31 := rt30
  let rt34 := rt31
  let rt35 := rt34
  let rt38 := rt35
  let rt40 := rt38
  let rt43 := rt41
  let rt44 := rt43
  let rt50 := rt48
  let rt54 := rt52
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_create_default_context_L696_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt17 rt19 rt22 rt24 rt26 rt27 rt30 rt31 rt34 rt35 rt38 rt40 rt41 rt43 rt44 rt48 rt50 rt52 rt54 g1 arg0 g3 call5 g9 a12 g15 a18 g21 g23 call25 a28 g29 a32 g33 a36 res37 res39 arg1 m45 .null arg2 arg3 call47 g49 call51
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_42 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_get_default_verify_paths_L394_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_ssl" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_ssl_py_get_default_verify_paths_L394_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt28 : Rt) (rt34 : Rt) (rt40 : Rt) (rt53 : Rt) (rt55 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val) (m11 : Val) (call13 : Val) (m16 : Val) (g18 : Val) (call20 : Val) (m25 : Val) (call27 : Val) (g29 : Val) (g31 : Val) (call33 : Val) (g35 : Val) (g37 : Val) (call39 : Val) (neg41 : Val) (sl43 : Val) (g45 : Val) (a48 : Val) (m50 : Val) (call52 : Val) (call54 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_PEM_cert_to_DER_cert_L1552_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "startswith" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PEM_HEADER" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    (ConcreteMethodRead (rt7) (arg0) "strip" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteMethodRead (rt14) (call13) "endswith" (m16)) →
    (ConcreteGlobalRead (rt14) f "PEM_FOOTER" (g18)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [g18])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) true) →
    (ConcreteMethodRead (rt21) (arg0) "strip" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "len" (g29)) →
    (ConcreteGlobalRead (rt28) f "PEM_HEADER" (g31)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [g31])) ([]) (rt28) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteGlobalRead (rt34) f "len" (g35)) →
    (ConcreteGlobalRead (rt34) f "PEM_FOOTER" (g37)) →
    (ConcreteExtCall2 ext (g35) ((withSelf (.null) [g37])) ([]) (rt34) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteNeg (call39) (neg41)) →
    (ConcreteGetItem ({ rt40 with heap := (rt40).heap.push (.slice (call33) (neg41) .none) }) (call27) (.ref (rt40).heap.size) (sl43)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt40 with heap := (rt40).heap.push (.slice (call33) (neg41) .none) }) f "base64" (g45)) →
    (ConcreteAttrRead2 ({ rt40 with heap := (rt40).heap.push (.slice (call33) (neg41) .none) }) (g45) "decodebytes" (a48)) →
    (ConcreteMethodRead ({ rt40 with heap := (rt40).heap.push (.slice (call33) (neg41) .none) }) (sl43) "encode" (m50)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [.str "ASCII", .str "strict"])) ([]) ({ rt40 with heap := (rt40).heap.push (.slice (call33) (neg41) .none) }) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteExtCall2 ext (a48) ((withSelf (.null) [call52])) ([]) (rt53) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (call54) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt7 rt14 rt21 rt28 rt34 rt40 rt53 rt55 arg0 m2 g4 call6 m11 call13 m16 g18 call20 m25 call27 g29 g31 call33 g35 g37 call39 neg41 sl43 g45 a48 m50 call52 call54 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hcall_1 hp_12 hgm_13 hlg_14 hcall_2 hp_18 htr_19 hgm_20 hcall_3 hp_24 hlg_25 hlg_26 hcall_4 hp_30 hlg_31 hlg_32 hcall_5 hp_36 hng_37 hgi_38 hp_39 hlg_40 hga_41 hgm_42 hcall_6 hp_46 hcall_7 hp_50
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt15 := rt14
  let rt19 := rt15
  let rt23 := rt21
  let rt24 := rt23
  let rt30 := rt28
  let rt32 := rt30
  let rt36 := rt34
  let rt38 := rt36
  let rt42 := rt40
  let rt44 := { rt42 with heap := (rt42).heap.push (.slice (call33) (neg41) .none) }
  let rt46 := rt44
  let rt47 := rt46
  let rt49 := rt47
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_PEM_cert_to_DER_cert_L1552_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt14 rt15 rt19 rt21 rt23 rt24 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt47 rt49 rt53 rt55 arg0 m2 .null g4 call6 m11 .null call13 m16 .null g18 call20 m25 .null call27 g29 g31 call33 g35 g37 call39 neg41 sl43 g45 a48 m50 .null call52 call54
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_36 (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_37) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_38) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_46 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_50

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt24 : Rt) (rt25 : Rt) (rt31 : Rt) (rt33 : Rt) (rt37 : Rt) (k_2 : Val) (cf2 : Val) (arg0 : Val) (a4 : Val) (a8 : Val) (a12 : Val) (a14 : Val) (m16 : Val) (a19 : Val) (a21 : Val) (callkw23 : Val) (arg2 : Val) (g28 : Val) (dv30 : Val) (sup32 : Val) (sa34 : Val) (arg1 : Val) (call36 : Val) (kw22 : List String) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_SSLSocket__real_connect_L1438_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "server_side" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_connected" (a8)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sslobj" (a12)) →
    ((a12 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "context" (a14)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a14) "_wrap_socket" (m16)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "server_hostname" (a19)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_session" (a21)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw22 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [arg0, .bool false, a19, arg0, a21])) (kw22) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt24) (callkw23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "_sslobj" (callkw23)) →
    (ConcreteTruthy (rt25) (arg2) true) →
    (ConcreteGlobalRead (rt25) f "super" (g28)) →
    (cellGet (cf2) (rt25) = .ok dv30 rt31) →
    ((dv30 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g28) ((if (37 &&& 2 != 0) || (g28 == .cls "super") then [dv30, arg0] else [])) ([]) (rt31) (rt33) (sup32)) →
    (ConcreteAttrRead2 (rt33) (sup32) "connect_ex" (sa34)) →
    (ConcreteExtCall2 ext (sa34) ((withSelf (.null) [arg1])) ([]) (rt33) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt37) (call36) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (call36) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt24 rt25 rt31 rt33 rt37 k_2 cf2 arg0 a4 a8 a12 a14 m16 a19 a21 callkw23 arg2 g28 dv30 sup32 sa34 arg1 call36 kw22 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hga_6 htr_7 hga_8 htr_9 hga_10 hp_11 hga_12 hgm_13 hga_14 hga_15 hp_16 hcall_0 hp_20 hsa_21 htr_22 hlg_23 hp_24 hp_25 hcall_1 hga_27 hcall_2 hp_31 hp_32 htr_33
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt15
  let rt20 := rt18
  let rt27 := rt25
  let rt29 := rt27
  let rt35 := rt33
  let rt39 := rt37
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_SSLSocket__real_connect_L1438_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt7 rt10 rt11 rt13 rt15 rt18 rt20 rt24 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 k_2 cf2 arg0 a4 a8 a12 a14 m16 .null a19 a21 callkw23 arg2 g28 dv30 sup32 sa34 arg1 call36 kw22 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) hp_24 hp_25 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 hp_32 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_SSLSocket_accept_L1474_code k_1)) →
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
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_SSLSocket_accept_L1474_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt19 : Rt) (rt24 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (a14 : Val) (m16 : Val) (call18 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_SSLSocket_do_handshake_L1428_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_connected" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "gettimeout" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call9) (.float (UInt64.ofNat 0)) (.bool false)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_sslobj" (a14)) →
    (ConcreteMethodRead (rt10) (a14) "do_handshake" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (arg0) "settimeout" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [call9])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt5 rt10 rt19 rt24 arg0 m2 call4 m7 call9 a14 m16 call18 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hp_11 hcm_12 hga_13 hgm_14 hcall_2 hp_18 hgm_19 hcall_3 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_SSLSocket_do_handshake_L1428_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt13 rt15 rt19 rt20 rt24 arg0 m2 .null call4 m7 .null call9 a14 m16 .null call18 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt18 : Rt) (rt20 : Rt) (rt26 : Rt) (rt34 : Rt) (k_1 : Val) (k_2 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (k_10 : Val) (mod1 : Val) (impv3 : Val) (mod5 : Val) (impv7 : Val) (m10 : Val) (arg0 : Val) (res12 : Val) (m15 : Val) (call17 : Val) (call19 : Val) (res21 : Val) (res23 : Val) (call25 : Val) (res27 : Val) (res29 : Val) (res31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_cert_time_to_seconds_L1512_code k_1 k_2 k_4 k_5 k_6 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "time" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "strptime" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "calendar" (k_2) (Val.int 0) (rt4) (rt6) (mod5)) →
    (ConcreteExtIsLazyImport ext (mod5) (rt6) (rt6) false) →
    (ConcreteExtImportFrom ext (mod5) "timegm" (rt6) (rt8) (impv7)) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt8) (k_10) "index" (m10)) →
    (ConcreteBinOp2 (rt8) 26 (arg0) (k_4) (res12)) →
    (ConcreteMethodRead (rt8) (res12) "title" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt8) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteBinOp2 (rt20) 0 (call19) (Val.int 1) (res21)) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt20) 26 (arg0) (k_5) (res23)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [res23, .str " %d %H:%M:%S %Y GMT"])) ([]) (rt20) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt26) 26 (call25) (Val.int 0) (res27)) →
    (ConcreteBinOp2 ({ rt26 with heap := (rt26).heap.push (.tuple ([res27, res21] : List Val).toArray) }) 26 (call25) (k_6) (res29)) →
    (ConcreteBinOp2 ({ rt26 with heap := (rt26).heap.push (.tuple ([res27, res21] : List Val).toArray) }) 0 (.ref (rt26).heap.size) (res29) (res31)) →
    (ConcreteExtCall2 ext (impv7) ((withSelf (.null) [res31])) ([]) ({ rt26 with heap := (rt26).heap.push (.tuple ([res27, res21] : List Val).toArray) }) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt2 rt4 rt6 rt8 rt18 rt20 rt26 rt34 k_1 k_2 k_4 k_5 k_6 k_10 mod1 impv3 mod5 impv7 m10 arg0 res12 m15 call17 call19 res21 res23 call25 res27 res29 res31 call33 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 him_5 hlz_6 hif_7 hp_8 hp_9 hp_10 hgm_11 hbo_12 hgm_13 hcall_0 hp_17 hcall_1 hp_21 hbo_22 hp_23 hbo_24 hcall_2 hp_28 hp_29 hbo_30 hbo_31 hbo_32 hcall_3 hp_36
  let rt9 := rt8
  let rt13 := rt9
  let rt14 := rt13
  let rt22 := rt20
  let rt24 := rt22
  let rt28 := rt26
  let rt30 := { rt28 with heap := (rt28).heap.push (.tuple ([res27, res21] : List Val).toArray) }
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_ssl_py_cert_time_to_seconds_L1512_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 k_1 k_2 k_4 k_5 k_6 k_10 mod1 impv3 mod5 impv7 m10 .null arg0 res12 m15 .null call17 call19 res21 res23 call25 res27 res29 res31 call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_5 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_6) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_7) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 hp_29 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_stat_py_filemode_L164_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "enumerate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_stat_py_filemode_L164_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt11 : Rt) (rt12 : Rt) (arg2 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (arg0 : Val) (g8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist___init___L1239_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 18 (arg2) (.float (UInt64.ofNat 0)) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_mu" (call5)) →
    (ConcreteGlobalRead (rt7) f "float" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg2])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_sigma" (call10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt6 rt7 rt11 rt12 arg2 g3 arg1 call5 arg0 g8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hlg_4 hcall_0 hp_8 hsa_9 hlg_10 hcall_1 hp_14 hsa_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist___init___L1239_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 rt11 rt12 arg2 g3 arg1 call5 arg0 g8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (arg1 : Val) (g5 : Val) (arg0 : Val) (a8 : Val) (a10 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist_inv_cdf_L1273_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (arg1) (.float (UInt64.ofNat 0)) (.bool false)) →
    (ConcreteCompare 188 (arg1) (.float (UInt64.ofNat 4607182418800017408)) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_normal_dist_inv_cdf" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_mu" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sigma" (a10)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, a8, a10])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt12 arg1 g5 arg0 a8 a10 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hcm_3 hlg_4 hga_5 hga_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist_inv_cdf_L1273_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 arg1 g5 arg0 a8 a10 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt38 : Rt) (rt54 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (a12 : Val) (a14 : Val) (a16 : Val) (a20 : Val) (a22 : Val) (res27 : Val) (g29 : Val) (a32 : Val) (a34 : Val) (res35 : Val) (call37 : Val) (g41 : Val) (a44 : Val) (res45 : Val) (g47 : Val) (res49 : Val) (res51 : Val) (call53 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist_overlap_L1298_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "NormalDist" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (3 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg1) "_sigma" (a10)) →
    (ConcreteAttrRead2 (rt6) (arg1) "_mu" (a12)) →
    (ConcreteAttrRead2 ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }) (arg0) "_sigma" (a14)) →
    (ConcreteAttrRead2 ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }) (arg0) "_mu" (a16)) →
    (ConcreteCompare 18 (.ref (rt6).heap.size) (.ref ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.size) (.bool false)) →
    (ConcreteAttrRead2 ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) (arg0) "variance" (a20)) →
    (ConcreteAttrRead2 ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) (arg1) "variance" (a22)) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteTruthy ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) (a20) true) →
    (ConcreteTruthy ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) (a22) true) →
    (ConcreteBinOp2 ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) 10 (a22) (a20) (res27)) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) f "fabs" (g29)) →
    (ConcreteAttrRead2 ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) (arg1) "_mu" (a32)) →
    (ConcreteAttrRead2 ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) (arg0) "_mu" (a34)) →
    (ConcreteBinOp2 ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) 10 (a32) (a34) (res35)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [res35])) ([]) ({ { rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10, a12] : List Val).toArray) }).heap.push (.tuple ([a14, a16] : List Val).toArray) }) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt38) (res27) false) →
    (ConcreteGlobalRead (rt38) f "erfc" (g41)) →
    (ConcreteAttrRead2 (rt38) (arg0) "_sigma" (a44)) →
    (ConcreteBinOp2 (rt38) 5 (.float (UInt64.ofNat 4611686018427387904)) (a44) (res45)) →
    (ConcreteGlobalRead (rt38) f "_SQRT2" (g47)) →
    (ConcreteBinOp2 (rt38) 5 (res45) (g47) (res49)) →
    (ConcreteBinOp2 (rt38) 11 (call37) (res49) (res51)) →
    (ConcreteExtCall2 ext (g41) ((withSelf (.null) [res51])) ([]) (rt38) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (call53) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt6 rt38 rt54 g1 arg1 g3 call5 arg0 a10 a12 a14 a16 a20 a22 res27 g29 a32 a34 res35 call37 g41 a44 res45 g47 res49 res51 call53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hp_9 hp_10 hga_11 hga_12 hga_13 hga_14 hcm_15 hga_16 hga_17 hp_18 hp_19 htr_20 htr_21 hbo_22 hp_23 hlg_24 hga_25 hga_26 hbo_27 hcall_1 hp_31 hp_32 htr_33 hlg_34 hga_35 hbo_36 hlg_37 hbo_38 hbo_39 hcall_2 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := { rt11 with heap := (rt11).heap.push (.tuple ([a10, a12] : List Val).toArray) }
  let rt15 := rt13
  let rt17 := { rt15 with heap := (rt15).heap.push (.tuple ([a14, a16] : List Val).toArray) }
  let rt19 := rt17
  let rt21 := rt19
  let rt24 := rt21
  let rt26 := rt24
  let rt28 := rt26
  let rt30 := rt28
  let rt31 := rt30
  let rt33 := rt31
  let rt36 := rt33
  let rt40 := rt38
  let rt42 := rt40
  let rt43 := rt42
  let rt46 := rt43
  let rt48 := rt46
  let rt50 := rt48
  let rt52 := rt50
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist_overlap_L1298_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt24 rt26 rt28 rt30 rt31 rt33 rt36 rt38 rt40 rt42 rt43 rt46 rt48 rt50 rt52 rt54 g1 arg1 g3 call5 arg0 a10 a12 a14 a16 a20 a22 res27 g29 a32 a34 res35 call37 g41 a44 res45 g47 res49 res51 call53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_31 hp_32 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_38) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_43

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist_samples_L1251_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "random" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_NormalDist_samples_L1251_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt28 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (m7 : Val) (call9 : Val) (res11 : Val) (g13 : Val) (res15 : Val) (res17 : Val) (g21 : Val) (res23 : Val) (res25 : Val) (call27 : Val) (res29 : Val) (res31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__float_sqrt_of_frac_L1718_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bit_length" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg1) "bit_length" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteBinOp2 (rt10) 10 (call4) (call9) (res11)) →
    (ConcreteGlobalRead (rt10) f "_sqrt_bit_width" (g13)) →
    (ConcreteBinOp2 (rt10) 10 (res11) (g13) (res15)) →
    (ConcreteBinOp2 (rt10) 2 (res15) (Val.int 2) (res17)) →
    (2 < f.fast.size) →
    (ConcreteCompare 188 (res17) (Val.int 0) (.bool true)) →
    (ConcreteGlobalRead (rt10) f "_integer_sqrt_of_frac_rto" (g21)) →
    (ConcreteBinOp2 (rt10) 5 (Val.int 2) (res17) (res23)) →
    (ConcreteBinOp2 (rt10) 3 (arg1) (res23) (res25)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [arg0, res25])) ([]) (rt10) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteBinOp2 (rt28) 3 (call27) (res17) (res29)) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt28) 11 (res29) (Val.int 1) (res31)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (res31) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt5 rt10 rt28 arg0 m2 call4 arg1 m7 call9 res11 g13 res15 res17 g21 res23 res25 call27 res29 res31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hbo_12 hlg_13 hbo_14 hbo_15 hp_16 hcm_17 hlg_18 hbo_19 hbo_20 hcall_2 hp_24 hbo_25 hp_26 hp_27 hbo_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt22 := rt19
  let rt24 := rt22
  let rt26 := rt24
  let rt30 := rt28
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__float_sqrt_of_frac_L1718_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt30 rt32 arg0 m2 .null call4 arg1 m7 .null call9 res11 g13 res15 res17 g21 res23 res25 call27 res29 res31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26 hp_27 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__mean_stdev_L1759_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_ss" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__mean_stdev_L1759_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (arg0 : Val) (res1 : Val) (g3 : Val) (call5 : Val) (res9 : Val) (res11 : Val) (res13 : Val) (res15 : Val) (res17 : Val) (res19 : Val) (res21 : Val) (res23 : Val) (res25 : Val) (res27 : Val) (res29 : Val) (res31 : Val) (res33 : Val) (res35 : Val) (res37 : Val) (res39 : Val) (res41 : Val) (res43 : Val) (res45 : Val) (res47 : Val) (res49 : Val) (res51 : Val) (res53 : Val) (res55 : Val) (res57 : Val) (res59 : Val) (res61 : Val) (res63 : Val) (res65 : Val) (res67 : Val) (res69 : Val) (res71 : Val) (arg1 : Val) (arg2 : Val) (res73 : Val) (res75 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__normal_dist_inv_cdf_L1798_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (arg0) (.float (UInt64.ofNat 4602678819172646912)) (res1)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "fabs" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [res1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 58 (call5) (.float (UInt64.ofNat 4601327739284435763)) (.bool true)) →
    (ConcreteBinOp2 (rt6) 5 (res1) (res1) (res9)) →
    (ConcreteBinOp2 (rt6) 10 (.float (UInt64.ofNat 4595675721752085791)) (res9) (res11)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt6) 5 (.float (UInt64.ofNat 4657735942386061918)) (res11) (res13)) →
    (ConcreteBinOp2 (rt6) 0 (res13) (.float (UInt64.ofNat 4674827476905379300)) (res15)) →
    (ConcreteBinOp2 (rt6) 5 (res15) (res11) (res17)) →
    (ConcreteBinOp2 (rt6) 0 (res17) (.float (UInt64.ofNat 4679358881790922528)) (res19)) →
    (ConcreteBinOp2 (rt6) 5 (res19) (res11) (res21)) →
    (ConcreteBinOp2 (rt6) 0 (res21) (.float (UInt64.ofNat 4676544278872945962)) (res23)) →
    (ConcreteBinOp2 (rt6) 5 (res23) (res11) (res25)) →
    (ConcreteBinOp2 (rt6) 0 (res25) (.float (UInt64.ofNat 4668774692810581789)) (res27)) →
    (ConcreteBinOp2 (rt6) 5 (res27) (res11) (res29)) →
    (ConcreteBinOp2 (rt6) 0 (res29) (.float (UInt64.ofNat 4656385964146671820)) (res31)) →
    (ConcreteBinOp2 (rt6) 5 (res31) (res11) (res33)) →
    (ConcreteBinOp2 (rt6) 0 (res33) (.float (UInt64.ofNat 4638888522547872622)) (res35)) →
    (ConcreteBinOp2 (rt6) 5 (res35) (res11) (res37)) →
    (ConcreteBinOp2 (rt6) 0 (res37) (.float (UInt64.ofNat 4614809563971907445)) (res39)) →
    (ConcreteBinOp2 (rt6) 5 (res39) (res1) (res41)) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt6) 5 (.float (UInt64.ofNat 4662468607032707945)) (res11) (res43)) →
    (ConcreteBinOp2 (rt6) 0 (res43) (.float (UInt64.ofNat 4673626204911283830)) (res45)) →
    (ConcreteBinOp2 (rt6) 5 (res45) (res11) (res47)) →
    (ConcreteBinOp2 (rt6) 0 (res47) (.float (UInt64.ofNat 4675635249645155518)) (res49)) →
    (ConcreteBinOp2 (rt6) 5 (res49) (res11) (res51)) →
    (ConcreteBinOp2 (rt6) 0 (res51) (.float (UInt64.ofNat 4671560417331794534)) (res53)) →
    (ConcreteBinOp2 (rt6) 5 (res53) (res11) (res55)) →
    (ConcreteBinOp2 (rt6) 0 (res55) (.float (UInt64.ofNat 4662652995949152415)) (res57)) →
    (ConcreteBinOp2 (rt6) 5 (res57) (res11) (res59)) →
    (ConcreteBinOp2 (rt6) 0 (res59) (.float (UInt64.ofNat 4649255776660534263)) (res61)) →
    (ConcreteBinOp2 (rt6) 5 (res61) (res11) (res63)) →
    (ConcreteBinOp2 (rt6) 0 (res63) (.float (UInt64.ofNat 4631151889196391093)) (res65)) →
    (ConcreteBinOp2 (rt6) 5 (res65) (res11) (res67)) →
    (ConcreteBinOp2 (rt6) 0 (res67) (.float (UInt64.ofNat 4607182418800017408)) (res69)) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt6) 11 (res41) (res69) (res71)) →
    (7 < f.fast.size) →
    (ConcreteBinOp2 (rt6) 5 (res71) (arg2) (res73)) →
    (ConcreteBinOp2 (rt6) 0 (arg1) (res73) (res75)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 87) f none rt = .ok (res75) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt6 arg0 res1 g3 call5 res9 res11 res13 res15 res17 res19 res21 res23 res25 res27 res29 res31 res33 res35 res37 res39 res41 res43 res45 res47 res49 res51 res53 res55 res57 res59 res61 res63 res65 res67 res69 res71 arg1 arg2 res73 res75 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hp_4 hlg_5 hcall_0 hp_9 hcm_10 hbo_11 hbo_12 hp_13 hbo_14 hbo_15 hbo_16 hbo_17 hbo_18 hbo_19 hbo_20 hbo_21 hbo_22 hbo_23 hbo_24 hbo_25 hbo_26 hbo_27 hbo_28 hp_29 hbo_30 hbo_31 hbo_32 hbo_33 hbo_34 hbo_35 hbo_36 hbo_37 hbo_38 hbo_39 hbo_40 hbo_41 hbo_42 hbo_43 hp_44 hbo_45 hp_46 hbo_47 hbo_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt10 := rt7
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
  let rt32 := rt30
  let rt34 := rt32
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  let rt46 := rt44
  let rt48 := rt46
  let rt50 := rt48
  let rt52 := rt50
  let rt54 := rt52
  let rt56 := rt54
  let rt58 := rt56
  let rt60 := rt58
  let rt62 := rt60
  let rt64 := rt62
  let rt66 := rt64
  let rt68 := rt66
  let rt70 := rt68
  let rt72 := rt70
  let rt74 := rt72
  let rt76 := rt74
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__normal_dist_inv_cdf_L1798_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 rt50 rt52 rt54 rt56 rt58 rt60 rt62 rt64 rt66 rt68 rt70 rt72 rt74 rt76 arg0 res1 g3 call5 res9 res11 res13 res15 res17 res19 res21 res23 res25 res27 res29 res31 res33 res35 res37 res39 res41 res43 res45 res47 res49 res51 res53 res55 res57 res59 res61 res63 res65 res67 res69 res71 arg1 arg2 res73 res75
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) hp_29 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_38) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_40) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43) hp_44 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) hp_46 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_47) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_48)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__quartic_invcdf_estimate_L885_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 58 (arg0) (.float (UInt64.ofNat 4602678819172646912)) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__quartic_invcdf_estimate_L885_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__triweight_invcdf_estimate_L904_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 58 (arg0) (.float (UInt64.ofNat 4602678819172646912)) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py__triweight_invcdf_estimate_L904_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt12 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (rt18 : Rt) (rt20 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg4 : Val) (arg5 : Val) (g3 : Val) (res5 : Val) (g8 : Val) (res10 : Val) (fn13 : Val) (fn16 : Val) (fn19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_cosine_kernel_L922_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "pi" (g3)) →
    (ConcreteBinOp2 (rt2) 11 (g3) (Val.int 4) (res5)) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res5) (rt2) = .ok () rt7) →
    (ConcreteGlobalRead (rt7) f "pi" (g8)) →
    (ConcreteBinOp2 (rt7) 11 (g8) (Val.int 2) (res10)) →
    (cellSet (Val.ref (rt1).heap.size) (res10) (rt7) = .ok () rt12) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt12 with heap := (rt12).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt12).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt15 with heap := (rt15).heap.push (.tuple ([Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn16 rt17) →
    ((setFuncAttrBody 8 (.ref (rt15).heap.size) (fn16) : RM Unit) (rt17) = .ok () rt18) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt18) = .ok fn19 rt20) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 34) f none rt = .ok (.ref (rt20).heap.size) { { rt20 with heap := (rt20).heap.push (.tuple ([fn13, fn16, fn19, .float (UInt64.ofNat 4607182418800017408)] : List Val).toArray) } with pyRecursionRemaining := ({ rt20 with heap := (rt20).heap.push (.tuple ([fn13, fn16, fn19, .float (UInt64.ofNat 4607182418800017408)] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt1 rt2 rt7 rt12 rt14 rt15 rt17 rt18 rt20 k_1 k_2 k_3 arg4 arg5 g3 res5 g8 res10 fn13 fn16 fn19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hbo_7 hp_8 hlg_9 hbo_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20
  let rt4 := rt2
  let rt6 := rt4
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_cosine_kernel_L922_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 rt7 rt9 rt11 rt12 rt14 rt15 rt17 rt18 rt20 k_1 k_2 k_3 arg4 arg5 g3 res5 g8 res10 fn13 fn16 fn19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_10) hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt6 : Rt) (rt10 : Rt) (rt18 : Rt) (rt21 : Rt) (rt25 : Rt) (rt28 : Rt) (rt32 : Rt) (rt33 : Rt) (rt35 : Rt) (rt37 : Rt) (rt38 : Rt) (rt40 : Rt) (rt42 : Rt) (k_3 : Val) (k_4 : Val) (arg4 : Val) (arg5 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (arg1 : Val) (call9 : Val) (g15 : Val) (call17 : Val) (res19 : Val) (g22 : Val) (call24 : Val) (res26 : Val) (g29 : Val) (fn31 : Val) (call34 : Val) (fn36 : Val) (call39 : Val) (call41 : Val) (res43 : Val) (res45 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_covariance_L658_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "len" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 119 (call9) (call5) (.bool false)) →
    (ConcreteCompare 18 (call5) (Val.int 2) (.bool false)) →
    (ConcreteGlobalRead (rt10) f "fsum" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteBinOp2 (rt18) 11 (call17) (call5) (res19)) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res19) (rt18) = .ok () rt21) →
    (ConcreteGlobalRead (rt21) f "fsum" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg1])) ([]) (rt21) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteBinOp2 (rt25) 11 (call24) (call5) (res26)) →
    (cellSet (Val.ref (rt1).heap.size) (res26) (rt25) = .ok () rt28) →
    (ConcreteGlobalRead (rt28) f "sumprod" (g29)) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt28 with heap := (rt28).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn31 rt32) →
    ((setFuncAttrBody 8 (.ref (rt28).heap.size) (fn31) : RM Unit) (rt32) = .ok () rt33) →
    (ConcreteExtCall2 ext (fn31) ((withSelf (arg0) [])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_4) : RM Val) ({ rt35 with heap := (rt35).heap.push (.tuple ([Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn36 rt37) →
    ((setFuncAttrBody 8 (.ref (rt35).heap.size) (fn36) : RM Unit) (rt37) = .ok () rt38) →
    (ConcreteExtCall2 ext (fn36) ((withSelf (arg1) [])) ([]) (rt38) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [call34, call39])) ([]) (rt40) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt42) 10 (call5) (Val.int 1) (res43)) →
    (ConcreteBinOp2 (rt42) 11 (call41) (res43) (res45)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (res45) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt1 rt2 rt6 rt10 rt18 rt21 rt25 rt28 rt32 rt33 rt35 rt37 rt38 rt40 rt42 k_3 k_4 arg4 arg5 g3 arg0 call5 g7 arg1 call9 g15 call17 res19 g22 call24 res26 g29 fn31 call34 fn36 call39 call41 res43 res45 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hcall_0 hp_12 hp_13 hlg_14 hcall_1 hp_18 hcm_19 hcm_20 hlg_21 hcall_2 hp_25 hbo_26 hp_27 hlg_28 hcall_3 hp_32 hbo_33 hp_34 hlg_35 hp_36 hp_37 hcall_4 hp_41 hp_42 hp_43 hcall_5 hp_47 hcall_6 hp_51 hp_52 hbo_53 hbo_54
  let rt4 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt20 := rt18
  let rt23 := rt21
  let rt27 := rt25
  let rt30 := rt28
  let rt44 := rt42
  let rt46 := rt44
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_covariance_L658_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt18 rt20 rt21 rt23 rt25 rt27 rt28 rt30 rt32 rt33 rt35 rt37 rt38 rt40 rt42 rt44 rt46 k_3 k_4 arg4 arg5 g3 arg0 call5 g7 arg1 call9 g15 call17 res19 g22 call24 res26 g29 fn31 call34 fn36 call39 call41 res43 res45
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) hp_36 hp_37 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41 hp_42 hp_43 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_47 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51 hp_52 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_53) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_54)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt16 : Rt) (rt22 : Rt) (rt30 : Rt) (rt34 : Rt) (rt43 : Rt) (rt46 : Rt) (rt49 : Rt) (rt53 : Rt) (rt54 : Rt) (rt56 : Rt) (rt57 : Rt) (rt61 : Rt) (rt63 : Rt) (rt65 : Rt) (rt66 : Rt) (k_9 : Val) (k_10 : Val) (k_11 : Val) (k_12 : Val) (arg0 : Val) (arg1 : Val) (arg8 : Val) (arg9 : Val) (arg10 : Val) (arg11 : Val) (arg12 : Val) (g8 : Val) (dv10 : Val) (call12 : Val) (dv15 : Val) (g19 : Val) (dv21 : Val) (res23 : Val) (g25 : Val) (g27 : Val) (call29 : Val) (dv33 : Val) (g37 : Val) (m40 : Val) (arg2 : Val) (call42 : Val) (res44 : Val) (res47 : Val) (res50 : Val) (fn52 : Val) (fn55 : Val) (arg3 : Val) (dv60 : Val) (cv62 : String) (cv64 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_kde_L936_code k_9 k_10 k_11 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg8)) } = rt3) →
    (8 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg9)) } = rt4) →
    (9 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg10)) } = rt5) →
    (10 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg11)) } = rt6) →
    (11 < f.fast.size) →
    ({ (rt6) with heap := (rt6).heap.push (.cell (arg12)) } = rt7) →
    (12 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "len" (g8)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [dv10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (cellSet (Val.ref (rt5).heap.size) (call12) (rt13) = .ok () rt14) →
    (cellGet (Val.ref (rt5).heap.size) (rt14) = .ok dv15 rt16) →
    ((dv15 : Val) ≠ Val.null) →
    (ConcreteTruthy (rt16) (dv15) true) →
    (ConcreteGlobalRead (rt16) f "isinstance" (g19)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt16) = .ok dv21 rt22) →
    ((dv21 : Val) ≠ Val.null) →
    (ConcreteBinOp2 (rt22) 26 (dv21) (Val.int 0) (res23)) →
    (ConcreteGlobalRead (rt22) f "int" (g25)) →
    (ConcreteGlobalRead (rt22) f "float" (g27)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [res23, .ref (rt22).heap.size])) ([]) ({ rt22 with heap := (rt22).heap.push (.tuple ([g25, g27] : List Val).toArray) }) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteTruthy (rt30) (call29) true) →
    (cellGet (Val.ref (rt1).heap.size) (rt30) = .ok dv33 rt34) →
    ((dv33 : Val) ≠ Val.null) →
    (ConcreteCompare 58 (dv33) (.float (UInt64.ofNat 0)) (.bool false)) →
    (ConcreteGlobalRead (rt34) f "_kernel_specs" (g37)) →
    (ConcreteMethodRead (rt34) (g37) "get" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [arg2])) ([]) (rt34) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (4 < f.fast.size) →
    ((call42 : Val) ≠ Val.none) →
    (ConcreteBinOp2 (rt43) 26 (call42) (.str "pdf") (res44)) →
    (cellSet (Val.ref (rt2).heap.size) (res44) (rt43) = .ok () rt46) →
    (ConcreteBinOp2 (rt46) 26 (call42) (.str "cdf") (res47)) →
    (cellSet (Val.ref (rt3).heap.size) (res47) (rt46) = .ok () rt49) →
    (ConcreteBinOp2 (rt49) 26 (call42) (.str "support") (res50)) →
    (5 < f.fast.size) →
    ((res50 : Val) = Val.none) →
    ((makeFuncBody P f.globals f.builtins (k_9) : RM Val) ({ rt49 with heap := (rt49).heap.push (.tuple ([Val.ref (rt2).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn52 rt53) →
    ((setFuncAttrBody 8 (.ref (rt49).heap.size) (fn52) : RM Unit) (rt53) = .ok () rt54) →
    (6 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_10) : RM Val) ({ rt54 with heap := (rt54).heap.push (.tuple ([Val.ref (rt3).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn55 rt56) →
    ((setFuncAttrBody 8 (.ref (rt54).heap.size) (fn55) : RM Unit) (rt56) = .ok () rt57) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt57) (arg3) true) →
    (cellGet (Val.ref (rt1).heap.size) (rt57) = .ok dv60 rt61) →
    ((dv60 : Val) ≠ Val.null) →
    (ConcreteExtRepr ext (dv60) (rt61) (rt63) (.str cv62)) →
    (ConcreteExtRepr ext (arg2) (rt63) (rt65) (.str cv64)) →
    (ConcreteAttrWrite (rt65) (rt66) (fn55) "__doc__" (.str (String.join (([Val.str "CDF estimate with h=", Val.str cv62, Val.str " and kernel=", Val.str cv64] : List Val).map fun | Val.str sv => sv | _ => "")))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 84) f none rt = .ok (fn55) { rt66 with pyRecursionRemaining := (rt66).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt11 rt13 rt14 rt16 rt22 rt30 rt34 rt43 rt46 rt49 rt53 rt54 rt56 rt57 rt61 rt63 rt65 rt66 k_9 k_10 k_11 k_12 arg0 arg1 arg8 arg9 arg10 arg11 arg12 g8 dv10 call12 dv15 g19 dv21 res23 g25 g27 call29 dv33 g37 m40 arg2 call42 res44 res47 res50 fn52 fn55 arg3 dv60 cv62 cv64 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hlg_23 hp_24 hp_25 hcall_0 hp_29 hp_30 hp_31 hp_32 htr_33 hlg_34 hp_35 hp_36 hbo_37 hlg_38 hlg_39 hcall_1 hp_43 htr_44 hp_45 hp_46 hcm_47 hlg_48 hgm_49 hcall_2 hp_53 hp_54 hp_55 hbo_56 hp_57 hbo_58 hp_59 hbo_60 hp_61 hp_62 hp_63 hp_64 hp_65 hp_66 hp_67 hp_68 htr_69 hp_70 hp_71 hrp_72 hrp_73 hsa_74
  let rt9 := rt7
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt26 := rt24
  let rt28 := rt26
  let rt32 := rt30
  let rt35 := rt34
  let rt38 := rt35
  let rt39 := rt38
  let rt45 := rt43
  let rt48 := rt46
  let rt51 := rt49
  let rt59 := rt57
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_kde_L936_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 rt11 rt13 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt35 rt38 rt39 rt43 rt45 rt46 rt48 rt49 rt51 rt53 rt54 rt56 rt57 rt59 rt61 rt63 rt65 rt66 k_9 k_10 k_11 k_12 arg0 arg1 arg8 arg9 arg10 arg11 arg12 g8 dv10 call12 dv15 g19 dv21 res23 g25 g27 call29 dv33 g37 m40 .null arg2 call42 res44 res47 res50 fn52 fn55 arg3 dv60 cv62 cv64
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) hp_24 hp_25 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_29 hp_30 hp_31 hp_32 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) hp_35 hp_36 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_43 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_44) hp_45 hp_46 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_49) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_53 hp_54 hp_55 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_56) hp_57 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_58) hp_59 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_60) hp_61 hp_62 hp_63 hp_64 hp_65 hp_66 hp_67 hp_68 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_69) hp_70 hp_71 (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_72) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_73) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_74)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt9 : Rt) (rt11 : Rt) (rt17 : Rt) (rt25 : Rt) (rt29 : Rt) (rt38 : Rt) (rt41 : Rt) (rt48 : Rt) (rt51 : Rt) (rt54 : Rt) (rt56 : Rt) (rt57 : Rt) (rt59 : Rt) (rt61 : Rt) (rt63 : Rt) (rt64 : Rt) (k_7 : Val) (arg0 : Val) (arg1 : Val) (arg8 : Val) (arg9 : Val) (arg10 : Val) (g6 : Val) (dv8 : Val) (call10 : Val) (g14 : Val) (dv16 : Val) (res18 : Val) (g20 : Val) (g22 : Val) (call24 : Val) (dv28 : Val) (g32 : Val) (m35 : Val) (arg2 : Val) (call37 : Val) (res39 : Val) (g42 : Val) (m45 : Val) (arg3 : Val) (call47 : Val) (a50 : Val) (a53 : Val) (fn55 : Val) (dv58 : Val) (cv60 : String) (cv62 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_kde_random_L1095_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg8)) } = rt3) →
    (8 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg9)) } = rt4) →
    (9 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg10)) } = rt5) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [dv8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteGlobalRead (rt11) f "isinstance" (g14)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteBinOp2 (rt17) 26 (dv16) (Val.int 0) (res18)) →
    (ConcreteGlobalRead (rt17) f "int" (g20)) →
    (ConcreteGlobalRead (rt17) f "float" (g22)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [res18, .ref (rt17).heap.size])) ([]) ({ rt17 with heap := (rt17).heap.push (.tuple ([g20, g22] : List Val).toArray) }) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteTruthy (rt25) (call24) true) →
    (cellGet (Val.ref (rt1).heap.size) (rt25) = .ok dv28 rt29) →
    ((dv28 : Val) ≠ Val.null) →
    (ConcreteCompare 58 (dv28) (.float (UInt64.ofNat 0)) (.bool false)) →
    (ConcreteGlobalRead (rt29) f "_kernel_specs" (g32)) →
    (ConcreteMethodRead (rt29) (g32) "get" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [arg2])) ([]) (rt29) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call37 : Val) ≠ Val.none) →
    (ConcreteBinOp2 (rt38) 26 (call37) (.str "invcdf") (res39)) →
    (cellSet (Val.ref (rt3).heap.size) (res39) (rt38) = .ok () rt41) →
    (ConcreteGlobalRead (rt41) f "_random" (g42)) →
    (ConcreteMethodRead (rt41) (g42) "Random" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [arg3])) ([]) (rt41) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt48) (call47) "random" (a50)) →
    (cellSet (Val.ref (rt4).heap.size) (a50) (rt48) = .ok () rt51) →
    (ConcreteAttrRead2 (rt51) (call47) "choice" (a53)) →
    (cellSet (Val.ref (rt2).heap.size) (a53) (rt51) = .ok () rt54) →
    ((makeFuncBody P f.globals f.builtins (k_7) : RM Val) ({ rt54 with heap := (rt54).heap.push (.tuple ([Val.ref (rt2).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size, Val.ref (rt3).heap.size, Val.ref (rt4).heap.size] : List Val).toArray) }) = .ok fn55 rt56) →
    ((setFuncAttrBody 8 (.ref (rt54).heap.size) (fn55) : RM Unit) (rt56) = .ok () rt57) →
    (7 < f.fast.size) →
    (cellGet (Val.ref (rt1).heap.size) (rt57) = .ok dv58 rt59) →
    ((dv58 : Val) ≠ Val.null) →
    (ConcreteExtRepr ext (dv58) (rt59) (rt61) (.str cv60)) →
    (ConcreteExtRepr ext (arg2) (rt61) (rt63) (.str cv62)) →
    (ConcreteAttrWrite (rt63) (rt64) (fn55) "__doc__" (.str (String.join (([Val.str "Random KDE selection with h=", Val.str cv60, Val.str " and kernel=", Val.str cv62] : List Val).map fun | Val.str sv => sv | _ => "")))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 73) f none rt = .ok (fn55) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt9 rt11 rt17 rt25 rt29 rt38 rt41 rt48 rt51 rt54 rt56 rt57 rt59 rt61 rt63 rt64 k_7 arg0 arg1 arg8 arg9 arg10 g6 dv8 call10 g14 dv16 res18 g20 g22 call24 dv28 g32 m35 arg2 call37 res39 g42 m45 arg3 call47 a50 a53 fn55 dv58 cv60 cv62 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hlg_17 hp_18 hp_19 hcall_0 hp_23 hp_24 htr_25 hlg_26 hp_27 hp_28 hbo_29 hlg_30 hlg_31 hcall_1 hp_35 htr_36 hp_37 hp_38 hcm_39 hlg_40 hgm_41 hcall_2 hp_45 hp_46 hp_47 hbo_48 hp_49 hlg_50 hgm_51 hcall_3 hp_55 hp_56 hga_57 hp_58 hga_59 hp_60 hp_61 hp_62 hp_63 hp_64 hp_65 hrp_66 hrp_67 hsa_68
  let rt7 := rt5
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  let rt27 := rt25
  let rt30 := rt29
  let rt33 := rt30
  let rt34 := rt33
  let rt40 := rt38
  let rt43 := rt41
  let rt44 := rt43
  let rt49 := rt48
  let rt52 := rt51
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_kde_random_L1095_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt30 rt33 rt34 rt38 rt40 rt41 rt43 rt44 rt48 rt49 rt51 rt52 rt54 rt56 rt57 rt59 rt61 rt63 rt64 k_7 arg0 arg1 arg8 arg9 arg10 g6 dv8 call10 g14 dv16 res18 g20 g22 call24 dv28 g32 m35 .null arg2 call37 res39 g42 m45 .null arg3 call47 a50 a53 fn55 dv58 cv60 cv62
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 hp_19 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_23 hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) hp_27 hp_28 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) hp_37 hp_38 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_45 hp_46 hp_47 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_48) hp_49 (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_55 hp_56 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_57) hp_58 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_59) hp_60 hp_61 hp_62 hp_63 hp_64 hp_65 (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_66) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_67) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_68)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt18 : Rt) (rt23 : Rt) (rt27 : Rt) (rt31 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (res11 : Val) (res13 : Val) (g15 : Val) (call17 : Val) (g19 : Val) (callkw22 : Val) (g24 : Val) (arg1 : Val) (call26 : Val) (g28 : Val) (call30 : Val) (res32 : Val) (res34 : Val) (res36 : Val) (res38 : Val) (res40 : Val) (res42 : Val) (res44 : Val) (res46 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_median_grouped_L396_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sorted" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call3])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteBinOp2 (rt8) 2 (call7) (Val.int 2) (res11)) →
    (ConcreteBinOp2 (rt8) 26 (call3) (res11) (res13)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "bisect_left" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call3, res13])) ([]) (rt8) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "bisect_right" (g19)) →
    (kwNames (k_2) (rt18) = .ok kw21 (rt18)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [call3, res13, call17])) (kw21) (rt18) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt23) f "float" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg1])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "float" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [res13])) ([]) (rt27) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt31) 11 (call26) (.float (UInt64.ofNat 4611686018427387904)) (res32)) →
    (ConcreteBinOp2 (rt31) 10 (call30) (res32) (res34)) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (ConcreteBinOp2 (rt31) 10 (callkw22) (call17) (res36)) →
    (8 < f.fast.size) →
    (ConcreteBinOp2 (rt31) 11 (call7) (Val.int 2) (res38)) →
    (ConcreteBinOp2 (rt31) 10 (res38) (call17) (res40)) →
    (ConcreteBinOp2 (rt31) 5 (call26) (res40) (res42)) →
    (ConcreteBinOp2 (rt31) 11 (res42) (res36) (res44)) →
    (ConcreteBinOp2 (rt31) 0 (res34) (res44) (res46)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (res46) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt4 rt8 rt18 rt23 rt27 rt31 k_2 g1 arg0 call3 g5 call7 res11 res13 g15 call17 g19 callkw22 g24 arg1 call26 g28 call30 res32 res34 res36 res38 res40 res42 res44 res46 kw21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hp_13 htr_14 hbo_15 hbo_16 hp_17 hlg_18 hcall_2 hp_22 hp_23 hlg_24 hp_25 hcall_3 hp_29 hp_30 hlg_31 hcall_4 hp_35 hp_36 hlg_37 hcall_5 hp_41 hp_42 hbo_43 hbo_44 hp_45 hp_46 hbo_47 hp_48 hbo_49 hbo_50 hbo_51 hbo_52 hbo_53
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt25 := rt23
  let rt29 := rt27
  let rt33 := rt31
  let rt35 := rt33
  let rt37 := rt35
  let rt39 := rt37
  let rt41 := rt39
  let rt43 := rt41
  let rt45 := rt43
  let rt47 := rt45
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_median_grouped_L396_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt43 rt45 rt47 k_2 g1 arg0 call3 g5 call7 res11 res13 g15 call17 g19 callkw22 g24 arg1 call26 g28 call30 res32 res34 res36 res38 res40 res42 res44 res46 kw21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 hp_42 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_44) hp_45 hp_46 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_47) hp_48 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_50) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_51) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_52) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_53)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt10 : Rt) (rt11 : Rt) (rt15 : Rt) (rt18 : Rt) (rt20 : Rt) (rt21 : Rt) (rt23 : Rt) (rt24 : Rt) (rt26 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg4 : Val) (arg5 : Val) (g3 : Val) (g5 : Val) (res7 : Val) (call9 : Val) (g12 : Val) (call14 : Val) (neg16 : Val) (fn19 : Val) (fn22 : Val) (fn25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_normal_kernel_L822_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "sqrt" (g3)) →
    (ConcreteGlobalRead (rt2) f "pi" (g5)) →
    (ConcreteBinOp2 (rt2) 5 (Val.int 2) (g5) (res7)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [res7])) ([]) (rt2) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (cellSet (Val.ref (rt1).heap.size) (call9) (rt10) = .ok () rt11) →
    (ConcreteGlobalRead (rt11) f "sqrt" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [Val.int 2])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteNeg (call14) (neg16)) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (neg16) (rt15) = .ok () rt18) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt18 with heap := (rt18).heap.push (.tuple ([Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn19 rt20) →
    ((setFuncAttrBody 8 (.ref (rt18).heap.size) (fn19) : RM Unit) (rt20) = .ok () rt21) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt21 with heap := (rt21).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn22 rt23) →
    ((setFuncAttrBody 8 (.ref (rt21).heap.size) (fn22) : RM Unit) (rt23) = .ok () rt24) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt24) = .ok fn25 rt26) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.ref (rt26).heap.size) { { rt26 with heap := (rt26).heap.push (.tuple ([fn19, fn22, fn25, .none] : List Val).toArray) } with pyRecursionRemaining := ({ rt26 with heap := (rt26).heap.push (.tuple ([fn19, fn22, fn25, .none] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt1 rt2 rt10 rt11 rt15 rt18 rt20 rt21 rt23 rt24 rt26 k_1 k_2 k_3 arg4 arg5 g3 g5 res7 call9 g12 call14 neg16 fn19 fn22 fn25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hlg_7 hbo_8 hcall_0 hp_12 hp_13 hlg_14 hcall_1 hp_18 hng_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26 hp_27 hp_28 hp_29
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt13 := rt11
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_normal_kernel_L822_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt15 rt17 rt18 rt20 rt21 rt23 rt24 rt26 k_1 k_2 k_3 arg4 arg5 g3 g5 res7 call9 g12 call14 neg16 fn19 fn22 fn25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_19) hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26 hp_27 hp_28 hp_29

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt11 : Rt) (k_0 : Val) (k_1 : Val) (k_2 : Val) (fn1 : Val) (fn3 : Val) (g5 : Val) (g7 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_quartic_kernel_L896_code k_0 k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt2) = .ok fn3 rt4) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_newton_raphson" (g5)) →
    (ConcreteGlobalRead (rt4) f "_quartic_invcdf_estimate" (g7)) →
    (kwNames (k_2) (rt4) = .ok kw9 (rt4)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [g7, fn3, fn1])) (kw9) (rt4) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.ref (rt11).heap.size) { { rt11 with heap := (rt11).heap.push (.tuple ([fn1, fn3, callkw10, .float (UInt64.ofNat 4607182418800017408)] : List Val).toArray) } with pyRecursionRemaining := ({ rt11 with heap := (rt11).heap.push (.tuple ([fn1, fn3, callkw10, .float (UInt64.ofNat 4607182418800017408)] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt2 rt4 rt11 k_0 k_1 k_2 fn1 fn3 g5 g7 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hp_6 hcall_0 hp_10 hp_11 hp_12
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_quartic_kernel_L896_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt11 k_0 k_1 k_2 fn1 fn3 g5 g7 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt8 : Rt) (rt13 : Rt) (rt18 : Rt) (rt20 : Rt) (rt21 : Rt) (rt23 : Rt) (rt24 : Rt) (rt26 : Rt) (rt27 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (g4 : Val) (res6 : Val) (g9 : Val) (res11 : Val) (g14 : Val) (res16 : Val) (fn19 : Val) (fn22 : Val) (fn25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_sigmoid_kernel_L841_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg6)) } = rt3) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "pi" (g4)) →
    (ConcreteBinOp2 (rt3) 11 (Val.int 1) (g4) (res6)) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res6) (rt3) = .ok () rt8) →
    (ConcreteGlobalRead (rt8) f "pi" (g9)) →
    (ConcreteBinOp2 (rt8) 11 (Val.int 2) (g9) (res11)) →
    (cellSet (Val.ref (rt1).heap.size) (res11) (rt8) = .ok () rt13) →
    (ConcreteGlobalRead (rt13) f "pi" (g14)) →
    (ConcreteBinOp2 (rt13) 11 (g14) (Val.int 2) (res16)) →
    (cellSet (Val.ref (rt2).heap.size) (res16) (rt13) = .ok () rt18) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt18 with heap := (rt18).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn19 rt20) →
    ((setFuncAttrBody 8 (.ref (rt18).heap.size) (fn19) : RM Unit) (rt20) = .ok () rt21) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt21 with heap := (rt21).heap.push (.tuple ([Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn22 rt23) →
    ((setFuncAttrBody 8 (.ref (rt21).heap.size) (fn22) : RM Unit) (rt23) = .ok () rt24) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt24 with heap := (rt24).heap.push (.tuple ([Val.ref (rt2).heap.size] : List Val).toArray) }) = .ok fn25 rt26) →
    ((setFuncAttrBody 8 (.ref (rt24).heap.size) (fn25) : RM Unit) (rt26) = .ok () rt27) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 41) f none rt = .ok (.ref (rt27).heap.size) { { rt27 with heap := (rt27).heap.push (.tuple ([fn19, fn22, fn25, .none] : List Val).toArray) } with pyRecursionRemaining := ({ rt27 with heap := (rt27).heap.push (.tuple ([fn19, fn22, fn25, .none] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt1 rt2 rt3 rt8 rt13 rt18 rt20 rt21 rt23 rt24 rt26 rt27 k_1 k_2 k_3 arg4 arg5 arg6 g4 res6 g9 res11 g14 res16 fn19 fn22 fn25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 hbo_10 hp_11 hlg_12 hbo_13 hp_14 hlg_15 hbo_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26 hp_27
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := rt13
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_sigmoid_kernel_L841_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 rt7 rt8 rt10 rt12 rt13 rt15 rt17 rt18 rt20 rt21 rt23 rt24 rt26 rt27 k_1 k_2 k_3 arg4 arg5 arg6 g4 res6 g9 res11 g14 res16 fn19 fn22 fn25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_16) hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26 hp_27

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt11 : Rt) (k_0 : Val) (k_1 : Val) (k_2 : Val) (fn1 : Val) (fn3 : Val) (g5 : Val) (g7 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_triweight_kernel_L913_code k_0 k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt2) = .ok fn3 rt4) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_newton_raphson" (g5)) →
    (ConcreteGlobalRead (rt4) f "_triweight_invcdf_estimate" (g7)) →
    (kwNames (k_2) (rt4) = .ok kw9 (rt4)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [g7, fn3, fn1])) (kw9) (rt4) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.ref (rt11).heap.size) { { rt11 with heap := (rt11).heap.push (.tuple ([fn1, fn3, callkw10, .float (UInt64.ofNat 4607182418800017408)] : List Val).toArray) } with pyRecursionRemaining := ({ rt11 with heap := (rt11).heap.push (.tuple ([fn1, fn3, callkw10, .float (UInt64.ofNat 4607182418800017408)] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt2 rt4 rt11 k_0 k_1 k_2 fn1 fn3 g5 g7 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hp_6 hcall_0 hp_10 hp_11 hp_12
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_statistics_py_triweight_kernel_L913_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt11 k_0 k_1 k_2 fn1 fn3 g5 g7 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Formatter__vformat_L218_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[5]? = some arg5) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg5) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 k_4 arg5 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Formatter__vformat_L218_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg5 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Formatter_get_field_L307_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_string" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Formatter_get_field_L307_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Template___init_subclass___L78_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Template___init_subclass___L78_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt11 : Rt) (rt17 : Rt) (mod1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (g8 : Val) (call10 : Val) (g12 : Val) (a15 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Template__compile_pattern_L83_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "re" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt2) (arg0) "__dict__" (a4)) →
    (ConcreteMethodRead (rt2) (a4) "get" (m6)) →
    (ConcreteGlobalRead (rt2) f "_TemplatePattern" (g8)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "pattern", g8])) ([]) (rt2) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "isinstance" (g12)) →
    (ConcreteAttrRead2 (rt11) (mod1) "Pattern" (a15)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call10, a15])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call10) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt2 rt11 rt17 mod1 arg0 a4 m6 g8 call10 g12 a15 call16 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hga_3 hgm_4 hlg_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hcall_1 hp_16 htr_17
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_string___init___py_Template__compile_pattern_L83_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt17 rt19 mod1 arg0 a4 m6 .null g8 call10 g12 a15 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_string_templatelib_py__template_unpickle_L20_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "itertools" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_string_templatelib_py__template_unpickle_L20_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_4 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_in_table_a1_L18_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "unicodedata_320" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "category" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 119 (call5) (.str "Cn") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.bool false) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 k_4 g1 a4 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_in_table_a1_L18_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 k_4 g1 a4 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_in_table_c22_L412_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ord" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 18 (call3) (Val.int 128) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_in_table_c22_L412_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_3 : Val) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_in_table_c4_L427_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ord" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 18 (call3) (.int (64976)) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt4 k_3 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_in_table_c4_L427_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 k_3 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_map_table_b2_L386_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "map_table_b3" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bf.w22bf_Lib_stringprep_py_map_table_b2_L386_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt21 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (arg1 : Val) (g13 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen___exit___L1279_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stdout" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stderr" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stdin" (a10)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "KeyboardInterrupt" (g13)) →
    (ConcreteCompare 88 (arg1) (g13) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "wait" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt21 k_1 arg0 a2 a6 a10 arg1 g13 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 htr_5 hga_6 htr_7 hlg_8 hcm_9 hgm_10 hcall_0 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen___exit___L1279_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt14 rt15 rt17 rt21 k_1 arg0 a2 a6 a10 arg1 g13 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt14 : Rt) (rt18 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (fmt5 : Val) (a8 : Val) (fmt9 : Val) (a12 : Val) (g15 : Val) (call17 : Val) (cv13 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen___repr___L1251_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (∀ sv, (a4 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a4) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (fmt5)) →
    (ConcreteAttrRead2 (rt6) (arg0) "returncode" (a8)) →
    (∀ sv, (a8 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a8) (.null) (rt6) (rt10) (fmt9)) →
    (ConcreteAttrRead2 (rt10) (arg0) "args" (a12)) →
    (ConcreteExtRepr ext (a12) (rt10) (rt14) (.str cv13)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "len" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [.str (String.join (([Val.str "<", fmt5, Val.str ": returncode: ", fmt9, Val.str " args: ", Val.str cv13, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteCompare 148 (call17) (Val.int 80) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.str (String.join (([Val.str "<", fmt5, Val.str ": returncode: ", fmt9, Val.str " args: ", Val.str cv13, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt6 rt10 rt14 rt18 k_4 arg0 a2 a4 fmt5 a8 fmt9 a12 g15 call17 cv13 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hfm_4 hga_5 hp_6 hfm_7 hga_8 hrp_9 hp_10 hlg_11 hcall_0 hp_15 hcm_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt6
  let rt11 := rt10
  let rt16 := rt14
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen___repr___L1251_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt19 k_4 arg0 a2 a4 fmt5 a8 fmt9 a12 g15 call17 cv13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt30 : Rt) (rt31 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (g19 : Val) (arg1 : Val) (arg4 : Val) (arg6 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__close_pipe_fds_L1463_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (f.fast[6]? = some arg6) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "_devnull", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "contextlib" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "ExitStack" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "_mswindows" (g19)) →
    (ConcreteTruthy (rt18) (g19) false) →
    (ConcreteCompare 119 (arg1) (.int (-1)) (.bool false)) →
    (ConcreteCompare 119 (arg4) (.int (-1)) (.bool false)) →
    (ConcreteCompare 119 (arg6) (.int (-1)) (.bool false)) →
    ((call3 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt18) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "_closed_child_pipe_fds" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt4 rt10 rt13 rt16 rt18 rt30 rt31 g1 arg0 call3 g5 a8 call9 sm11 sself12 sm14 sself15 call17 g19 arg1 arg4 arg6 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hlg_10 hga_11 hcall_1 hp_15 hls_16 hls_17 hcall_2 hp_21 hp_22 hlg_23 htr_24 hcm_25 hcm_26 hcm_27 hp_28 hcall_3 hp_32 hsa_33
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt20 := rt18
  let rt22 := rt20
  let rt23 := rt22
  let rt25 := rt23
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__close_pipe_fds_L1463_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt13 rt16 rt18 rt20 rt22 rt23 rt25 rt27 rt30 rt31 g1 arg0 call3 g5 a8 call9 sm11 sself12 sm14 sself15 call17 g19 arg1 arg4 arg6 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_27) hp_28 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt9 : Rt) (rt15 : Rt) (rt21 : Rt) (rt23 : Rt) (rt36 : Rt) (rt38 : Rt) (rt61 : Rt) (rt63 : Rt) (k_9 : Val) (arg2 : Val) (g2 : Val) (arg1 : Val) (g4 : Val) (g6 : Val) (call8 : Val) (arg10 : Val) (dv14 : Val) (g16 : Val) (a19 : Val) (dv20 : Val) (arg6 : Val) (arg7 : Val) (call22 : Val) (g24 : Val) (g28 : Val) (a31 : Val) (m33 : Val) (dv35 : Val) (call37 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg11 : Val) (arg14 : Val) (arg16 : Val) (arg22 : Val) (arg23 : Val) (arg18 : Val) (arg19 : Val) (arg20 : Val) (arg21 : Val) (arg0 : Val) (m58 : Val) (dv60 : Val) (arg17 : Val) (arg12 : Val) (arg13 : Val) (arg15 : Val) (call62 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__execute_child_L1992_code k_9)) →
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
    (f.fast[10]? = some arg10) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    (f.fast[13]? = some arg13) →
    (f.fast[14]? = some arg14) →
    (f.fast[15]? = some arg15) →
    (f.fast[16]? = some arg16) →
    (f.fast[17]? = some arg17) →
    (f.fast[18]? = some arg18) →
    (f.fast[19]? = some arg19) →
    (f.fast[20]? = some arg20) →
    (f.fast[21]? = some arg21) →
    (f.fast[22]? = some arg22) →
    (f.fast[23]? = some arg23) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "isinstance" (g2)) →
    (ConcreteGlobalRead (rt1) f "str" (g4)) →
    (ConcreteGlobalRead (rt1) f "bytes" (g6)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1, .ref (rt1).heap.size])) ([]) ({ rt1 with heap := (rt1).heap.push (.tuple ([g4, g6] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (1 < f.fast.size) →
    (ConcreteTruthy ({ rt9 with heap := (rt9).heap.push (.list ([arg1] : List Val).toArray) }) (arg10) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ rt9 with heap := (rt9).heap.push (.list ([arg1] : List Val).toArray) }) = .ok dv14 rt15) →
    ((dv14 : Val) ≠ Val.null) →
    ((dv14 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt15) f "sys" (g16)) →
    (ConcreteAttrRead2 (rt15) (g16) "audit" (a19)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt15) = .ok dv20 rt21) →
    ((dv20 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [.str "subprocess.Popen", dv20, .ref (rt9).heap.size, arg6, arg7])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteGlobalRead (rt23) f "_USE_POSIX_SPAWN" (g24)) →
    (ConcreteTruthy (rt23) (g24) true) →
    (ConcreteGlobalRead (rt23) f "os" (g28)) →
    (ConcreteAttrRead2 (rt23) (g28) "path" (a31)) →
    (ConcreteMethodRead (rt23) (a31) "dirname" (m33)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt23) = .ok dv35 rt36) →
    ((dv35 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [dv35])) ([]) (rt36) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteTruthy (rt38) (call37) true) →
    ((arg3 : Val) = Val.none) →
    (ConcreteTruthy (rt38) (arg4) false) →
    (ConcreteTruthy (rt38) (arg5) false) →
    ((arg6 : Val) = Val.none) →
    (ConcreteCompare 88 (arg11) (.int (-1)) (.bool true)) →
    (ConcreteCompare 88 (arg14) (.int (-1)) (.bool true)) →
    (ConcreteCompare 88 (arg16) (.int (-1)) (.bool true)) →
    (ConcreteTruthy (rt38) (arg22) false) →
    (ConcreteCompare 88 (arg23) (.int (-1)) (.bool true)) →
    ((arg18 : Val) = Val.none) →
    ((arg19 : Val) = Val.none) →
    ((arg20 : Val) = Val.none) →
    (ConcreteCompare 18 (arg21) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead (rt38) (arg0) "_posix_spawn" (m58)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt38) = .ok dv60 rt61) →
    ((dv60 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (m58) ((withSelf (.null) [.ref (rt9).heap.size, dv60, arg7, arg17, arg4, arg11, arg12, arg13, arg14, arg15, arg16])) ([]) (rt61) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 93) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt1 rt9 rt15 rt21 rt23 rt36 rt38 rt61 rt63 k_9 arg2 g2 arg1 g4 g6 call8 arg10 dv14 g16 a19 dv20 arg6 arg7 call22 g24 g28 a31 m33 dv35 call37 arg3 arg4 arg5 arg11 arg14 arg16 arg22 arg23 arg18 arg19 arg20 arg21 arg0 m58 dv60 arg17 arg12 arg13 arg15 call62 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hlg_24 hlg_25 hlg_26 hcall_0 hp_30 htr_31 hp_32 htr_33 hp_34 hp_35 hp_36 hlg_37 hga_38 hp_39 hp_40 hcall_1 hp_44 hlg_45 htr_46 hlg_47 hga_48 hgm_49 hp_50 hp_51 hcall_2 hp_55 htr_56 hp_57 htr_58 htr_59 hp_60 hcm_61 hcm_62 hcm_63 htr_64 hcm_65 hp_66 hp_67 hp_68 hcm_69 hgm_70 hp_71 hp_72 hcall_3 hp_76
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt11 := rt9
  let rt13 := { rt11 with heap := (rt11).heap.push (.list ([arg1] : List Val).toArray) }
  let rt17 := rt15
  let rt18 := rt17
  let rt25 := rt23
  let rt27 := rt25
  let rt29 := rt27
  let rt30 := rt29
  let rt32 := rt30
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  let rt45 := rt44
  let rt47 := rt45
  let rt49 := rt47
  let rt52 := rt49
  let rt53 := rt52
  let rt55 := rt53
  let rt57 := rt55
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__execute_child_L1992_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt27 rt29 rt30 rt32 rt36 rt38 rt40 rt42 rt44 rt45 rt47 rt49 rt52 rt53 rt55 rt57 rt61 rt63 k_9 arg2 g2 arg1 g4 g6 call8 arg10 dv14 g16 a19 dv20 arg6 arg7 call22 g24 g28 a31 m33 .null dv35 call37 arg3 arg4 arg5 arg11 arg14 arg16 arg22 arg23 arg18 arg19 arg20 arg21 arg0 m58 .null dv60 arg17 arg12 arg13 arg15 call62
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_30 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31) hp_32 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) hp_34 hp_35 hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) hp_39 hp_40 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_44 (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_49) hp_50 hp_51 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_55 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_56) hp_57 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_58) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_59) hp_60 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_61) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_62) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_63) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_64) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_65) hp_66 hp_67 hp_68 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_69) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_70) hp_71 hp_72 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_76

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (sm6 : Val) (sself7 : Val) (sm9 : Val) (sself10 : Val) (call12 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__get_handles_L1888_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (7 < f.fast.size) →
    (6 < f.fast.size) →
    (9 < f.fast.size) →
    (8 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_on_error_fd_closer" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 1) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 0) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (10 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [.none, .none, .none])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.ref (rt15).heap.size) { { rt15 with heap := (rt15).heap.push (.tuple ([.int (-1), .int (-1), .int (-1), .int (-1), .int (-1), .int (-1)] : List Val).toArray) } with pyRecursionRemaining := ({ rt15 with heap := (rt15).heap.push (.tuple ([.int (-1), .int (-1), .int (-1), .int (-1), .int (-1), .int (-1)] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt5 rt8 rt11 rt13 rt15 arg0 m2 call4 sm6 sself7 sm9 sself10 call12 arg1 arg2 arg3 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hgm_10 hcall_0 hp_14 hls_15 hls_16 hcall_1 hp_20 hp_21 hp_22 hp_23 hp_24 hcall_2 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__get_handles_L1888_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt11 rt13 rt15 arg0 m2 .null call4 sm6 sself7 sm9 sself10 call12 arg1 arg2 arg3 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 hp_21 hp_22 hp_23 hp_24 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_3 : Val) (mp1 : Val) (arg4 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__posix_spawn_L1952_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (12 < f.fast.size) →
    (ConcreteTruthyErr (rt2) (rt5) (arg4) (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 rt5 k_3 mp1 arg4 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 htre_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen__posix_spawn_L1952_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_3 mp1 arg4 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_4)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen_communicate_L1351_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_communication_started" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_Popen_communicate_L1351_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py__can_use_kqueue_L885_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "all" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 k_1 k_2 k_3 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py__can_use_kqueue_L885_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (a4 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py__optim_args_from_interpreter_flags_L411_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (g1) "flags" (a4)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a4) "optimize" (a6)) →
    (1 < f.fast.size) →
    (ConcreteCompare 148 (a6) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P f rt g1 a4 a6 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hp_4 hcm_5
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py__optim_args_from_interpreter_flags_L411_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 g1 a4 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (arg1 : Val) (arg2 : Val) (callkw6 : Val) (sl8 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_getstatusoutput_L770_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "check_output" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "STDOUT" (g3)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .bool true, .bool true, g3, arg1, arg2])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGetItem ({ rt7 with heap := (rt7).heap.push (.slice (.int (-1)) (.none) .none) }) (callkw6) (.ref (rt7).heap.size) (sl8)) →
    (ConcreteCompare 88 (sl8) (.str "\n") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.ref ({ rt7 with heap := (rt7).heap.push (.slice (.int (-1)) (.none) .none) }).heap.size) { { { rt7 with heap := (rt7).heap.push (.slice (.int (-1)) (.none) .none) } with heap := ({ rt7 with heap := (rt7).heap.push (.slice (.int (-1)) (.none) .none) }).heap.push (.tuple ([Val.int 0, callkw6] : List Val).toArray) } with pyRecursionRemaining := ({ { rt7 with heap := (rt7).heap.push (.slice (.int (-1)) (.none) .none) } with heap := ({ rt7 with heap := (rt7).heap.push (.slice (.int (-1)) (.none) .none) }).heap.push (.tuple ([Val.int 0, callkw6] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt7 k_1 g1 arg0 g3 arg1 arg2 callkw6 sl8 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hp_5 hcall_0 hp_9 hp_10 hp_11 hgi_12 hcm_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt9 := { rt7 with heap := (rt7).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_getstatusoutput_L770_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt7 rt9 rt10 k_1 g1 arg0 g3 arg1 arg2 callkw6 sl8 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_list2cmdline_L697_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "map" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_list2cmdline_L697_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard172_bridge_count : Nat := 75
def shard172_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard172_bridge_thm : shard172_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-172"
    pyFile := "Lib/smtplib.py"
    pyFns := ["libBridgesExt_shard_172"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (49 ok, 26 err; 30 pure, 45 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt172.lean"
    status := .proven
    prop := ``shard172_bridge_spec
    thm := some ``shard172_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt172
