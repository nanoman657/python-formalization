import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17m
import PyLean.Bytecode.Wave17n
import PyLean.Bytecode.Wave17o
import PyLean.Bytecode.Wave17p
import PyLean.Bytecode.Wave17q

/-!
PyLean.Tier2.LibBridgesExt98 — Auto-generated ConcreteBridgeExt2 Shards (Shard 98, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt98

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt17 : Rt) (rt24 : Rt) (rt29 : Rt) (rt36 : Rt) (rt44 : Rt) (rt47 : Rt) (rt50 : Rt) (rt53 : Rt) (rt55 : Rt) (rt62 : Rt) (rt64 : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (callkw5 : Val) (m8 : Val) (g10 : Val) (a13 : Val) (arg2 : Val) (a15 : Val) (call16 : Val) (m19 : Val) (a22 : Val) (call23 : Val) (m26 : Val) (call28 : Val) (m31 : Val) (a34 : Val) (call35 : Val) (m38 : Val) (m41 : Val) (call43 : Val) (callkw46 : Val) (sm48 : Val) (sself49 : Val) (sm51 : Val) (sself52 : Val) (call54 : Val) (m57 : Val) (a60 : Val) (call61 : Val) (call63 : Val) (a66 : Val) (kw4 : List String) (kw45 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser__for_helper_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, .bool false])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (arg0) "set_precedence" (m8)) →
    (ConcreteGlobalRead (rt6) f "_Precedence" (g10)) →
    (ConcreteAttrRead2 (rt6) (g10) "TUPLE" (a13)) →
    (ConcreteAttrRead2 (rt6) (arg2) "target" (a15)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a13, a15])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (arg0) "traverse" (m19)) →
    (ConcreteAttrRead2 (rt17) (arg2) "target" (a22)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [a22])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteMethodRead (rt24) (arg0) "write" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.str " in "])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "traverse" (m31)) →
    (ConcreteAttrRead2 (rt29) (arg2) "iter" (a34)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [a34])) ([]) (rt29) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteMethodRead (rt36) (arg0) "block" (m38)) →
    (ConcreteMethodRead (rt36) (arg0) "get_type_comment" (m41)) →
    (ConcreteExtCall2 ext (m41) ((withSelf (.null) [arg2])) ([]) (rt36) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (kwNames (k_3) (rt44) = .ok kw45 (rt44)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [call43])) (kw45) (rt44) (rt47) (callkw46)) →
    (rt47.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw46) (specialName 1) (rt47) (rt50) (some (sm48, sself49))) →
    (ConcreteExtLookupSpecial ext (callkw46) (specialName 0) (rt50) (rt53) (some (sm51, sself52))) →
    (ConcreteExtCall2 ext (sm51) ((withSelf (sself52) [])) ([]) (rt53) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteMethodRead (rt55) (arg0) "traverse" (m57)) →
    (ConcreteAttrRead2 (rt55) (arg2) "body" (a60)) →
    (ConcreteExtCall2 ext (m57) ((withSelf (.null) [a60])) ([]) (rt55) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm48) ((withSelf (sself49) [.none, .none, .none])) ([]) (rt62) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteAttrRead2 (rt64) (arg2) "orelse" (a66)) →
    (ConcreteTruthy (rt64) (a66) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 66) f none rt = .ok (.none) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt6 rt17 rt24 rt29 rt36 rt44 rt47 rt50 rt53 rt55 rt62 rt64 k_1 k_3 arg0 m2 arg1 callkw5 m8 g10 a13 arg2 a15 call16 m19 a22 call23 m26 call28 m31 a34 call35 m38 m41 call43 callkw46 sm48 sself49 sm51 sself52 call54 m57 a60 call61 call63 a66 kw4 kw45 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hp_4 hcall_0 hp_8 hgm_9 hlg_10 hga_11 hga_12 hcall_1 hp_16 hgm_17 hga_18 hcall_2 hp_22 hgm_23 hcall_3 hp_27 hgm_28 hga_29 hcall_4 hp_33 hgm_34 hgm_35 hcall_5 hp_39 hp_40 hcall_6 hp_44 hls_45 hls_46 hcall_7 hp_50 hgm_51 hga_52 hcall_8 hp_56 hcall_9 hp_60 hga_61 htr_62
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt11 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt18 := rt17
  let rt21 := rt18
  let rt25 := rt24
  let rt30 := rt29
  let rt33 := rt30
  let rt37 := rt36
  let rt40 := rt37
  let rt56 := rt55
  let rt59 := rt56
  let rt65 := rt64
  let rt68 := rt65
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser__for_helper_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt7 rt11 rt12 rt14 rt17 rt18 rt21 rt24 rt25 rt29 rt30 rt33 rt36 rt37 rt40 rt44 rt47 rt50 rt53 rt55 rt56 rt59 rt62 rt64 rt65 rt68 k_1 k_3 arg0 m2 .null arg1 callkw5 m8 .null g10 a13 arg2 a15 call16 m19 .null a22 call23 m26 .null call28 m31 .null a34 call35 m38 .null m41 .null call43 callkw46 sm48 sself49 sm51 sself52 call54 m57 .null a60 call61 call63 a66 kw4 kw45
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_45) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_46) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_50 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_56 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_60 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_61) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_62)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser__write_ftstring_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "write" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser__write_ftstring_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_do_visit_try_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "fill" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_do_visit_try_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt23 : Rt) (rt26 : Rt) (rt29 : Rt) (rt31 : Rt) (rt38 : Rt) (rt40 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (callkw9 : Val) (arg1 : Val) (a12 : Val) (a16 : Val) (m20 : Val) (call22 : Val) (sm24 : Val) (sself25 : Val) (sm27 : Val) (sself28 : Val) (call30 : Val) (m33 : Val) (a36 : Val) (call37 : Val) (call39 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_ExceptHandler_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_in_try_star" (a5)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) true) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw8 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "except*", .bool false])) (kw8) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg1) "type" (a12)) →
    (ConcreteTruthy (rt10) (a12) false) →
    (ConcreteAttrRead2 (rt10) (arg1) "name" (a16)) →
    (ConcreteTruthy (rt10) (a16) false) →
    (ConcreteMethodRead (rt10) (arg0) "block" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt10) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call22) (specialName 1) (rt23) (rt26) (some (sm24, sself25))) →
    (ConcreteExtLookupSpecial ext (call22) (specialName 0) (rt26) (rt29) (some (sm27, sself28))) →
    (ConcreteExtCall2 ext (sm27) ((withSelf (sself28) [])) ([]) (rt29) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteMethodRead (rt31) (arg0) "traverse" (m33)) →
    (ConcreteAttrRead2 (rt31) (arg1) "body" (a36)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [a36])) ([]) (rt31) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm24) ((withSelf (sself25) [.none, .none, .none])) ([]) (rt38) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt10 rt23 rt26 rt29 rt31 rt38 rt40 k_2 arg0 m2 a5 callkw9 arg1 a12 a16 m20 call22 sm24 sself25 sm27 sself28 call30 m33 a36 call37 call39 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 htr_4 hp_5 hcall_0 hp_9 hga_10 htr_11 hga_12 htr_13 hgm_14 hcall_1 hp_18 hls_19 hls_20 hcall_2 hp_24 hgm_25 hga_26 hcall_3 hp_30 hcall_4 hp_34
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt4
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt32 := rt31
  let rt35 := rt32
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_ExceptHandler_wp.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt7 rt10 rt11 rt14 rt15 rt18 rt19 rt23 rt26 rt29 rt31 rt32 rt35 rt38 rt40 k_2 arg0 m2 .null a5 callkw9 arg1 a12 a16 m20 .null call22 sm24 sself25 sm27 sself28 call30 m33 .null a36 call37 call39 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_19) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt18 : Rt) (rt21 : Rt) (rt24 : Rt) (rt26 : Rt) (rt33 : Rt) (rt35 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (callkw5 : Val) (m8 : Val) (arg1 : Val) (a11 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (sm19 : Val) (sself20 : Val) (sm22 : Val) (sself23 : Val) (call25 : Val) (m28 : Val) (a31 : Val) (call32 : Val) (call34 : Val) (a37 : Val) (a41 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_If_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "if ", .bool false])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (arg0) "traverse" (m8)) →
    (ConcreteAttrRead2 (rt6) (arg1) "test" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a11])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (arg0) "block" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 1) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 0) (rt21) (rt24) (some (sm22, sself23))) →
    (ConcreteExtCall2 ext (sm22) ((withSelf (sself23) [])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteMethodRead (rt26) (arg0) "traverse" (m28)) →
    (ConcreteAttrRead2 (rt26) (arg1) "body" (a31)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [a31])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [.none, .none, .none])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrRead2 (rt35) (arg1) "orelse" (a37)) →
    (ConcreteTruthy (rt35) (a37) false) →
    (ConcreteAttrRead2 (rt35) (arg1) "orelse" (a41)) →
    (ConcreteTruthy (rt35) (a41) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt6 rt13 rt18 rt21 rt24 rt26 rt33 rt35 k_1 arg0 m2 callkw5 m8 arg1 a11 call12 m15 call17 sm19 sself20 sm22 sself23 call25 m28 a31 call32 call34 a37 a41 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hcall_0 hp_7 hgm_8 hga_9 hcall_1 hp_13 hgm_14 hcall_2 hp_18 hls_19 hls_20 hcall_3 hp_24 hgm_25 hga_26 hcall_4 hp_30 hcall_5 hp_34 hga_35 htr_36 hga_37 htr_38
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt10 := rt7
  let rt14 := rt13
  let rt27 := rt26
  let rt30 := rt27
  let rt36 := rt35
  let rt39 := rt36
  let rt40 := rt39
  let rt43 := rt40
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_If_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt7 rt10 rt13 rt14 rt18 rt21 rt24 rt26 rt27 rt30 rt33 rt35 rt36 rt39 rt40 rt43 k_1 arg0 m2 .null callkw5 m8 .null arg1 a11 call12 m15 .null call17 sm19 sself20 sm22 sself23 call25 m28 .null a31 call32 call34 a37 a41 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_19) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_34 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt18 : Rt) (rt21 : Rt) (rt24 : Rt) (rt26 : Rt) (rt33 : Rt) (rt35 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (callkw5 : Val) (m8 : Val) (arg1 : Val) (a11 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (sm19 : Val) (sself20 : Val) (sm22 : Val) (sself23 : Val) (call25 : Val) (m28 : Val) (a31 : Val) (call32 : Val) (call34 : Val) (a37 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_While_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "while ", .bool false])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (arg0) "traverse" (m8)) →
    (ConcreteAttrRead2 (rt6) (arg1) "test" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a11])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (arg0) "block" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 1) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 0) (rt21) (rt24) (some (sm22, sself23))) →
    (ConcreteExtCall2 ext (sm22) ((withSelf (sself23) [])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteMethodRead (rt26) (arg0) "traverse" (m28)) →
    (ConcreteAttrRead2 (rt26) (arg1) "body" (a31)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [a31])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [.none, .none, .none])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrRead2 (rt35) (arg1) "orelse" (a37)) →
    (ConcreteTruthy (rt35) (a37) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt6 rt13 rt18 rt21 rt24 rt26 rt33 rt35 k_1 arg0 m2 callkw5 m8 arg1 a11 call12 m15 call17 sm19 sself20 sm22 sself23 call25 m28 a31 call32 call34 a37 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hcall_0 hp_7 hgm_8 hga_9 hcall_1 hp_13 hgm_14 hcall_2 hp_18 hls_19 hls_20 hcall_3 hp_24 hgm_25 hga_26 hcall_4 hp_30 hcall_5 hp_34 hga_35 htr_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt10 := rt7
  let rt14 := rt13
  let rt27 := rt26
  let rt30 := rt27
  let rt36 := rt35
  let rt39 := rt36
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_While_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt7 rt10 rt13 rt14 rt18 rt21 rt24 rt26 rt27 rt30 rt33 rt35 rt36 rt39 k_1 arg0 m2 .null callkw5 m8 .null arg1 a11 call12 m15 .null call17 sm19 sself20 sm22 sself23 call25 m28 .null a31 call32 call34 a37 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_19) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_34 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt22 : Rt) (rt25 : Rt) (rt28 : Rt) (rt30 : Rt) (rt37 : Rt) (rt39 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (callkw5 : Val) (m8 : Val) (arg1 : Val) (a11 : Val) (call12 : Val) (a15 : Val) (m19 : Val) (call21 : Val) (sm23 : Val) (sself24 : Val) (sm26 : Val) (sself27 : Val) (call29 : Val) (m32 : Val) (a35 : Val) (call36 : Val) (call38 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_match_case_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "case ", .bool false])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (ConcreteMethodRead (rt6) (arg0) "traverse" (m8)) →
    (ConcreteAttrRead2 (rt6) (arg1) "pattern" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a11])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (arg1) "guard" (a15)) →
    (ConcreteTruthy (rt13) (a15) false) →
    (ConcreteMethodRead (rt13) (arg0) "block" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt13) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call21) (specialName 1) (rt22) (rt25) (some (sm23, sself24))) →
    (ConcreteExtLookupSpecial ext (call21) (specialName 0) (rt25) (rt28) (some (sm26, sself27))) →
    (ConcreteExtCall2 ext (sm26) ((withSelf (sself27) [])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "traverse" (m32)) →
    (ConcreteAttrRead2 (rt30) (arg1) "body" (a35)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [a35])) ([]) (rt30) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm23) ((withSelf (sself24) [.none, .none, .none])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt13 rt22 rt25 rt28 rt30 rt37 rt39 k_1 arg0 m2 callkw5 m8 arg1 a11 call12 a15 m19 call21 sm23 sself24 sm26 sself27 call29 m32 a35 call36 call38 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hcall_0 hp_7 hgm_8 hga_9 hcall_1 hp_13 hga_14 htr_15 hgm_16 hcall_2 hp_20 hls_21 hls_22 hcall_3 hp_26 hgm_27 hga_28 hcall_4 hp_32 hcall_5 hp_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt10 := rt7
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  let rt31 := rt30
  let rt34 := rt31
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__ast_unparse_py_Unparser_visit_match_case_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt7 rt10 rt13 rt14 rt17 rt18 rt22 rt25 rt28 rt30 rt31 rt34 rt37 rt39 k_1 arg0 m2 .null callkw5 m8 .null arg1 a11 call12 a15 m19 .null call21 sm23 sself24 sm26 sself27 call29 m32 .null a35 call36 call38 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_21) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_36

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (cf2 : Val) (mp3 : Val) (arg0 : Val) (ev6 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__colorize_py_ThemeSection___post_init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp3 rt4) →
    (1 < f.fast.size) →
    (ConcreteAttrErr (rt4) (rt7) (arg0) "__dataclass_fields__" (ev6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev6)) (excFinalRt P { f with instrPtr := 6 } (ev6) (rt7))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt4 rt7 cf2 mp3 arg0 ev6 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_6 hgae_7
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__colorize_py_ThemeSection___post_init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 rt5 rt7 cf2 mp3 arg0 ev6 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun e => concrete_dictFromItems_nil e _ _) hp_6 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_7)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__colorize_py_decolor_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "ColorCodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__colorize_py_decolor_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__markupbase_py_ParserBase_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "lineno" (Val.int 1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "offset" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt1 rt2 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__markupbase_py_ParserBase_reset_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_3 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__py_abc_py_ABCMeta___subclasscheck___code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead2 (rt6) (arg0) "_abc_cache" (a10)) →
    (ConcreteContains (rt6) (a10) (arg1) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.bool true) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt6 k_3 g1 arg1 g3 call5 arg0 a10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hct_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__py_abc_py_ABCMeta___subclasscheck___wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 k_3 g1 arg1 g3 call5 arg0 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__py_abc_py_ABCMeta__dump_registry_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "print" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__py_abc_py_ABCMeta__dump_registry_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_Context_clear_flags_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "flags" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_Context_clear_flags_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_Context_clear_traps_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "traps" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_Context_clear_traps_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_Decimal___format___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (arg2 = .none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getcontext" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 k_1 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_Decimal___format___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (arg0 : Val) (g1 : Val) (g3 : Val) (g5 : Val) (g9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_setcontext_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DefaultContext" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BasicContext" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ExtendedContext" (g5)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3, g5] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (arg0) false) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3, g5] : List Val).toArray) }) f "_current_context_var" (g9)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3, g5] : List Val).toArray) }) (g9) "set" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg0])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3, g5] : List Val).toArray) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt15 arg0 g1 g3 g5 g9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hct_4 hlg_5 hgm_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := { rt6 with heap := (rt6).heap.push (.tuple ([g1, g3, g5] : List Val).toArray) }
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17m.w17m_Lib__pydecimal_py_setcontext_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 arg0 g1 g3 g5 g9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py_Context__regard_flags_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py_Context__regard_flags_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py__Log10Memoize___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "digits" (.str "23025850929940456840179914546843642076011014886")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py__Log10Memoize___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py__format_number_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) (rt2) f "_format_sign" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 k_2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py__format_number_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (impv5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py__group_lengths_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "itertools" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "chain" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteExtIsLazyImport ext (mod1) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod1) "repeat" (rt4) (rt6) (impv5)) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt6) (arg0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.ref (rt6).heap.size) { { rt6 with heap := (rt6).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ rt6 with heap := (rt6).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 mod1 impv3 impv5 arg0 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hlz_5 hif_6 hp_7 htr_8
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pydecimal_py__group_lengths_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 k_1 mod1 impv3 impv5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (concreteOMExt2_isLazyImport_of_ext P ext hlz_5) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_6) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_BufferedReader__reset_read_buf_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_read_buf" (.bytes [])) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_read_pos" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt1 rt2 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_BufferedReader__reset_read_buf_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_TextIOWrapper__configure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_encoding" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_TextIOWrapper__configure_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_TextIOWrapper__set_decoded_chars_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_decoded_chars" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_decoded_chars_used" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt1 rt2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__pyio_py_TextIOWrapper__set_decoded_chars_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (call7 : Val) (res9 : Val) (mp12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__threading_local_py__localimpl___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "id" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteBinOp2 (rt8) 0 (.str "_threading_local._localimpl.") (call7) (res9)) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "key" (res9)) →
    (mkDict (rt11) = .ok mp12 rt13) →
    (ConcreteAttrWrite (rt13) (rt15) (arg0) "dicts" (mp12)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt6 rt8 rt11 rt13 rt15 g1 g3 arg0 call5 call7 res9 mp12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 hcall_1 hp_10 hbo_11 hsa_12 hp_13 hsa_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt10 := rt8
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__threading_local_py__localimpl___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt14 rt15 g1 g3 arg0 call5 call7 res9 mp12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) hp_13 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt15 : Rt) (rt16 : Rt) (rt20 : Rt) (rt21 : Rt) (rt28 : Rt) (rt33 : Rt) (arg1 : Val) (arg2 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (call10 : Val) (g12 : Val) (call14 : Val) (g17 : Val) (call19 : Val) (g22 : Val) (m25 : Val) (call27 : Val) (m30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__threading_local_py_local___new___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "__new__" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "_localimpl" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrWrite ({ rt15 with heap := (rt15).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt16) (call14) "localargs" (.ref (rt15).heap.size)) →
    (ConcreteGlobalRead (rt16) f "RLock" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrWrite (rt20) (rt21) (call14) "locallock" (call19)) →
    (ConcreteGlobalRead (rt21) f "object" (g22)) →
    (ConcreteMethodRead (rt21) (g22) "__setattr__" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [call10, .str "_local__impl", call14])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteMethodRead (rt28) (call14) "create_dict" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (call10) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt11 rt15 rt16 rt20 rt21 rt28 rt33 arg1 arg2 g5 m8 arg0 call10 g12 call14 g17 call19 g22 m25 call27 m30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 htr_4 hlg_5 hgm_6 hcall_0 hp_10 hp_11 hlg_12 hcall_1 hp_16 hp_17 hsa_18 hlg_19 hcall_2 hp_23 hsa_24 hlg_25 hgm_26 hcall_3 hp_30 hgm_31 hcall_4 hp_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt13 := rt11
  let rt18 := rt16
  let rt23 := rt21
  let rt24 := rt23
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__threading_local_py_local___new___wp.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt15 rt16 rt18 rt20 rt21 rt23 rt24 rt28 rt29 rt33 arg1 arg2 g5 m8 .null arg0 call10 g12 call14 g17 call19 g22 m25 .null call27 m30 .null call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__weakrefset_py_WeakSet___contains___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "ref" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "TypeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__weakrefset_py_WeakSet___contains___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib__weakrefset_py_WeakSet___eq___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "NotImplemented" (g9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (g9) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 g1 arg1 arg0 a4 call5 g9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 htr_8 hlg_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib__weakrefset_py_WeakSet___eq___wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg1 arg0 a4 call5 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg1 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_abc_py_abstractclassmethod___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg1) "__isabstractmethod__" (.bool true) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt4 cf2 arg1 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsae_4
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_abc_py_abstractclassmethod___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg1 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_4)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_abc_py_abstractmethod_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "__isabstractmethod__" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (arg0) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_abc_py_abstractmethod_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg1 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_abc_py_abstractstaticmethod___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg1) "__isabstractmethod__" (.bool true) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt4 cf2 arg1 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsae_4
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_abc_py_abstractstaticmethod___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg1 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_4)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt17 : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (a10 : Val) (m14 : Val) (call16 : Val) (fmt18 : Val) (cv11 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py_ForwardRef___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "__forward_module__" (a2)) →
    (a2 = .none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "__forward_is_class__" (a4)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a4) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "__owner__" (a8)) →
    (a8 = .none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "__resolved_str__" (a10)) →
    (ConcreteExtRepr ext (a10) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt12) (.str cv11)) →
    (ConcreteMethodRead (rt12) (.str "") "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (∀ sv, (call16) ≠ .str sv) →
    (ConcreteExtFormat ext (call16) (.null) (rt17) (rt19) (fmt18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.str (String.join (([Val.str "ForwardRef(", Val.str cv11, fmt18, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt12 rt17 rt19 arg0 a2 a4 a8 a10 m14 call16 fmt18 cv11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 htr_5 hga_6 hp_7 hga_8 hrp_9 hgm_10 hcall_0 hp_14 hp_15 hfm_16
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py_ForwardRef___repr___wp.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt17 rt19 arg0 a2 a4 a8 a10 m14 .null call16 fmt18 cv11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_16)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__StringifierDict___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__StringifierDict___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__StringifierDict_transmogrify_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "stringifiers" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__StringifierDict_transmogrify_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (call9 : Val) (arg0 : Val) (arg4 : Val) (arg2 : Val) (arg7 : Val) (arg5 : Val) (arg3 : Val) (arg6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__Stringifier___init___code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ast" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "AST" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g7)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a6, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrWrite (rt10) (rt13) (arg0) "__arg__" (.none)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "__forward_is_argument__" (.bool false)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "__forward_is_class__" (arg4)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "__forward_module__" (.none)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "__code__" (.none)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "__ast_node__" (arg1)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "__globals__" (arg2)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "__extra_names__" (arg7)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "__cell__" (arg5)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "__owner__" (arg3)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "__stringifier_dict__" (arg6)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "__resolved_str_cache__" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt10 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt23 rt24 g1 arg1 g3 a6 g7 call9 arg0 arg4 arg2 arg7 arg5 arg3 arg6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hlg_9 hga_10 hlg_11 hcall_0 hp_15 htr_16 hsa_17 hsa_18 hsa_19 hsa_20 hsa_21 hsa_22 hsa_23 hsa_24 hsa_25 hsa_26 hsa_27 hsa_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17n.w17n_Lib_annotationlib_py__Stringifier___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt23 rt24 g1 arg1 g3 a6 g7 call9 arg0 arg4 arg2 arg7 arg5 arg3 arg6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt20 : Rt) (rt23 : Rt) (rt24 : Rt) (rt33 : Rt) (rt35 : Rt) (rt36 : Rt) (rt37 : Rt) (rt38 : Rt) (rt39 : Rt) (rt40 : Rt) (rt41 : Rt) (rt47 : Rt) (rt48 : Rt) (rt49 : Rt) (rt50 : Rt) (arg0 : Val) (g4 : Val) (a7 : Val) (call8 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (a22 : Val) (m26 : Val) (g28 : Val) (a31 : Val) (call32 : Val) (call34 : Val) (g42 : Val) (a45 : Val) (call46 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_timer_cancelled_count" (Val.int 0)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_closed" (.bool false)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_stopping" (.bool false)) →
    (ConcreteGlobalRead (rt3) f "collections" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "deque" (a7)) →
    (ConcreteExtCall2 ext (a7) ((withSelf (.null) [])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_ready" (call8)) →
    (ConcreteAttrWrite ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) (rt11) (arg0) "_scheduled" (.ref (rt10).heap.size)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_default_executor" (.none)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_internal_fds" (Val.int 0)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_thread_id" (.none)) →
    (ConcreteGlobalRead (rt14) f "time" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "get_clock_info" (a18)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [.str "monotonic"])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrRead2 (rt20) (call19) "resolution" (a22)) →
    (ConcreteAttrWrite (rt20) (rt23) (arg0) "_clock_resolution" (a22)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_exception_handler" (.none)) →
    (ConcreteMethodRead (rt24) (arg0) "set_debug" (m26)) →
    (ConcreteGlobalRead (rt24) f "coroutines" (g28)) →
    (ConcreteAttrRead2 (rt24) (g28) "_is_debug_mode" (a31)) →
    (ConcreteExtCall2 ext (a31) ((withSelf (.null) [])) ([]) (rt24) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [call32])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "_old_agen_hooks" (.none)) →
    (ConcreteAttrWrite (rt36) (rt37) (arg0) "slow_callback_duration" (.float (UInt64.ofNat 4591870180066957722))) →
    (ConcreteAttrWrite (rt37) (rt38) (arg0) "_current_handle" (.none)) →
    (ConcreteAttrWrite (rt38) (rt39) (arg0) "_task_factory" (.none)) →
    (ConcreteAttrWrite (rt39) (rt40) (arg0) "_coroutine_origin_tracking_enabled" (.bool false)) →
    (ConcreteAttrWrite (rt40) (rt41) (arg0) "_coroutine_origin_tracking_saved_depth" (.none)) →
    (ConcreteGlobalRead (rt41) f "weakref" (g42)) →
    (ConcreteAttrRead2 (rt41) (g42) "WeakSet" (a45)) →
    (ConcreteExtCall2 ext (a45) ((withSelf (.null) [])) ([]) (rt41) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteAttrWrite (rt47) (rt48) (arg0) "_asyncgens" (call46)) →
    (ConcreteAttrWrite (rt48) (rt49) (arg0) "_asyncgens_shutdown_called" (.bool false)) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "_executor_shutdown_called" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 80) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 rt10 rt11 rt12 rt13 rt14 rt20 rt23 rt24 rt33 rt35 rt36 rt37 rt38 rt39 rt40 rt41 rt47 rt48 rt49 rt50 arg0 g4 a7 call8 g15 a18 call19 a22 m26 g28 a31 call32 call34 g42 a45 call46 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10 hsa_11 hsa_12 hsa_13 hsa_14 hlg_15 hga_16 hcall_1 hp_20 hga_21 hsa_22 hsa_23 hgm_24 hlg_25 hga_26 hcall_2 hp_30 hcall_3 hp_34 hsa_35 hsa_36 hsa_37 hsa_38 hsa_39 hsa_40 hlg_41 hga_42 hcall_4 hp_46 hsa_47 hsa_48 hsa_49
  let rt5 := rt3
  let rt6 := rt5
  let rt16 := rt14
  let rt17 := rt16
  let rt21 := rt20
  let rt25 := rt24
  let rt29 := rt25
  let rt30 := rt29
  let rt43 := rt41
  let rt44 := rt43
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt10 rt11 rt12 rt13 rt14 rt16 rt17 rt20 rt21 rt23 rt24 rt25 rt29 rt30 rt33 rt35 rt36 rt37 rt38 rt39 rt40 rt41 rt43 rt44 rt47 rt48 rt49 rt50 arg0 g4 a7 call8 g15 a18 call19 a22 m26 .null g28 a31 call32 call34 g42 a45 call46
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40) (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_46 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_47) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_48) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt8 : Rt) (rt13 : Rt) (arg0 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (m10 : Val) (call12 : Val) (a15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__run_forever_cleanup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_stopping" (.bool false)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_thread_id" (.none)) →
    (ConcreteGlobalRead (rt2) f "events" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "_set_running_loop" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [.none])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteMethodRead (rt8) (arg0) "_set_coroutine_origin_tracking" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.bool false])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (arg0) "_old_agen_hooks" (a15)) →
    (a15 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt1 rt2 rt8 rt13 arg0 g3 a6 call7 m10 call12 a15 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hlg_3 hga_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13 hga_14 hp_15
  let rt4 := rt2
  let rt5 := rt4
  let rt9 := rt8
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop__run_forever_cleanup_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt9 rt13 rt14 arg0 g3 a6 call7 m10 .null call12 a15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (rt27 : Rt) (rt28 : Rt) (arg1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (g10 : Val) (a13 : Val) (arg2 : Val) (arg4 : Val) (arg3 : Val) (call14 : Val) (a17 : Val) (g20 : Val) (a23 : Val) (a25 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_call_at_code)) →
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
    (arg1 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_debug" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (ConcreteGlobalRead (rt5) f "events" (g10)) →
    (ConcreteAttrRead2 (rt5) (g10) "TimerHandle" (a13)) →
    (ConcreteExtCall2 ext (a13) ((withSelf (.null) [arg1, arg2, arg4, arg0, arg3])) ([]) (rt5) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt15) (call14) "_source_traceback" (a17)) →
    (ConcreteTruthy (rt15) (a17) false) →
    (ConcreteGlobalRead (rt15) f "heapq" (g20)) →
    (ConcreteAttrRead2 (rt15) (g20) "heappush" (a23)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_scheduled" (a25)) →
    (ConcreteExtCall2 ext (a23) ((withSelf (.null) [a25, call14])) ([]) (rt15) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteAttrWrite (rt27) (rt28) (call14) "_scheduled" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call14) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt5 rt15 rt27 rt28 arg1 arg0 m2 call4 a7 g10 a13 arg2 arg4 arg3 call14 a17 g20 a23 a25 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hga_11 htr_12 hlg_13 hga_14 hcall_1 hp_18 hp_19 hga_20 htr_21 hlg_22 hga_23 hga_24 hcall_2 hp_28 hsa_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  let rt12 := rt11
  let rt16 := rt15
  let rt19 := rt16
  let rt21 := rt19
  let rt22 := rt21
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_call_at_wp.2.2.2.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 rt12 rt15 rt16 rt19 rt21 rt22 rt24 rt27 rt28 arg1 arg0 m2 .null call4 a7 g10 a13 arg2 arg4 arg3 call14 a17 g20 a23 a25 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (m3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_set_debug_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_debug" (arg1)) →
    (ConcreteMethodRead (rt1) (arg0) "is_running" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt1 rt6 arg1 arg0 m3 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hgm_3 hcall_0 hp_7 htr_8
  let rt2 := rt1
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_set_debug_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt8 arg1 arg0 m3 .null call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_set_exception_handler_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_exception_handler" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_set_exception_handler_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_set_task_factory_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_task_factory" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_set_task_factory_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_stop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_stopping" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_BaseEventLoop_stop_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt23 : Rt) (rt24 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (arg3 : Val) (arg5 : Val) (arg4 : Val) (arg6 : Val) (arg7 : Val) (g18 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_Server___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_loop" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_sockets" (arg2)) →
    (ConcreteGlobalRead (rt2) f "weakref" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "WeakSet" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_clients" (call7)) →
    (ConcreteAttrWrite ({ rt9 with heap := (rt9).heap.push (.list ([] : List Val).toArray) }) (rt10) (arg0) "_waiters" (.ref (rt9).heap.size)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_protocol_factory" (arg3)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_backlog" (arg5)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_ssl_context" (arg4)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_ssl_handshake_timeout" (arg6)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_ssl_shutdown_timeout" (arg7)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_serving" (.bool false)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_serving_forever_fut" (.none)) →
    (ConcreteGlobalRead (rt17) f "contextvars" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "copy_context" (a21)) →
    (ConcreteExtCall2 ext (a21) ((withSelf (.null) [])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_context" (call22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt1 rt2 rt8 rt9 rt10 rt11 rt12 rt13 rt14 rt15 rt16 rt17 rt23 rt24 arg1 arg0 arg2 g3 a6 call7 arg3 arg5 arg4 arg6 arg7 g18 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hsa_8 hsa_9 hlg_10 hga_11 hcall_0 hp_15 hsa_16 hsa_17 hsa_18 hsa_19 hsa_20 hsa_21 hsa_22 hsa_23 hsa_24 hlg_25 hga_26 hcall_1 hp_30 hsa_31
  let rt4 := rt2
  let rt5 := rt4
  let rt19 := rt17
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_Server___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt9 rt10 rt11 rt12 rt13 rt14 rt15 rt16 rt17 rt19 rt20 rt23 rt24 arg1 arg0 arg2 g3 a6 call7 arg3 arg5 arg4 arg6 arg7 g18 a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_30 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_Server__wakeup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_waiters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py_Server__wakeup_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt11 : Rt) (rt16 : Rt) (rt17 : Rt) (rt22 : Rt) (rt23 : Rt) (rt26 : Rt) (rt31 : Rt) (rt36 : Rt) (rt41 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (arg0 : Val) (m13 : Val) (call15 : Val) (m19 : Val) (call21 : Val) (a25 : Val) (m28 : Val) (call30 : Val) (m33 : Val) (call35 : Val) (a38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__SendfileFallbackProtocol___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "transports" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "_FlowControlMixin" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "_transport" (arg1)) →
    (ConcreteMethodRead (rt11) (arg1) "get_protocol" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_proto" (call15)) →
    (ConcreteMethodRead (rt17) (arg1) "is_reading" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "_should_resume_reading" (call21)) →
    (ConcreteAttrRead2 (rt23) (arg1) "_protocol_paused" (a25)) →
    (ConcreteAttrWrite (rt23) (rt26) (arg0) "_should_resume_writing" (a25)) →
    (ConcreteMethodRead (rt26) (arg1) "pause_reading" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteMethodRead (rt31) (arg1) "set_protocol" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [arg0])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteAttrRead2 (rt36) (arg0) "_should_resume_writing" (a38)) →
    (ConcreteTruthy (rt36) (a38) false) →
    (ConcreteAttrWrite (rt36) (rt41) (arg0) "_write_ready_fut" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt8 rt11 rt16 rt17 rt22 rt23 rt26 rt31 rt36 rt41 g1 arg1 g3 a6 call7 arg0 m13 call15 m19 call21 a25 m28 call30 m33 call35 a38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hga_4 hcall_0 hp_8 htr_9 hsa_10 hgm_11 hcall_1 hp_15 hsa_16 hgm_17 hcall_2 hp_21 hsa_22 hga_23 hsa_24 hgm_25 hcall_3 hp_29 hgm_30 hcall_4 hp_34 hga_35 htr_36 hsa_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt11
  let rt18 := rt17
  let rt24 := rt23
  let rt27 := rt26
  let rt32 := rt31
  let rt37 := rt36
  let rt40 := rt37
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_events_py__SendfileFallbackProtocol___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 rt12 rt16 rt17 rt18 rt22 rt23 rt24 rt26 rt27 rt31 rt32 rt36 rt37 rt40 rt41 g1 arg1 g3 a6 call7 arg0 m13 .null call15 m19 .null call21 a25 m28 .null call30 m33 .null call35 a38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_9 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___init___code k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (13 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt4 k_9 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_9 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "proc" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "fd" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "pipe" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "disconnected" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt1 rt2 rt3 rt4 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hsa_5 hsa_6
  have hw := (PyLean.Bytecode.Wave17o.w17o_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt10 : Rt) (rt11 : Rt) (arg0 : Val) (a3 : Val) (m5 : Val) (a8 : Val) (arg1 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "disconnected" (.bool true)) →
    (ConcreteAttrRead2 (rt1) (arg0) "proc" (a3)) →
    (ConcreteMethodRead (rt1) (a3) "_pipe_connection_lost" (m5)) →
    (ConcreteAttrRead2 (rt1) (arg0) "fd" (a8)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [a8, arg1])) ([]) (rt1) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "proc" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt1 rt10 rt11 arg0 a3 m5 a8 arg1 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hsa_10
  let rt2 := rt1
  let rt4 := rt2
  let rt7 := rt4
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt7 rt10 rt11 arg0 a3 m5 .null a8 arg1 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt21 : Rt) (rt25 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (m8 : Val) (call10 : Val) (m15 : Val) (m18 : Val) (call20 : Val) (res22 : Val) (call24 : Val) (a27 : Val) (a29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_base_tasks_py__task_repr_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "base_futures" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_future_repr_info" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "cancelling" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteMethodRead (rt11) (call5) "insert" (m15)) →
    (ConcreteMethodRead (rt11) (arg0) "get_name" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt11) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteBinOp2 (rt21) 6 (.str "name=%r") (call20) (res22)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [Val.int 1, res22])) ([]) (rt21) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrRead2 (rt25) (arg0) "_fut_waiter" (a27)) →
    (a27 = .none) →
    (ConcreteAttrRead2 (rt25) (arg0) "_coro" (a29)) →
    (ConcreteTruthy (rt25) (a29) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (call5) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt6 rt11 rt21 rt25 g1 a4 arg0 call5 m8 call10 m15 m18 call20 res22 call24 a27 a29 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 htr_13 hgm_14 hgm_15 hcall_2 hp_19 hbo_20 hcall_3 hp_24 hga_25 hp_26 hga_27 htr_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt13 := rt11
  let rt14 := rt13
  let rt17 := rt14
  let rt23 := rt21
  let rt26 := rt25
  let rt28 := rt26
  let rt31 := rt28
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_base_tasks_py__task_repr_info_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt17 rt21 rt23 rt25 rt26 rt28 rt31 g1 a4 arg0 call5 m8 .null call10 m15 .null m18 .null call20 res22 call24 a27 a29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) hp_26 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt13 : Rt) (rt16 : Rt) (arg4 : Val) (arg0 : Val) (arg3 : Val) (arg1 : Val) (arg2 : Val) (a8 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_Handle___init___code)) →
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
    (arg4 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_context" (arg4)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_loop" (arg3)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_callback" (arg1)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_args" (arg2)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_cancelled" (.bool false)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_repr" (.none)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_loop" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "get_debug" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) false) →
    (ConcreteAttrWrite (rt13) (rt16) (arg0) "_source_traceback" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt13 rt16 arg4 arg0 arg3 arg1 arg2 a8 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hga_12 hgm_13 hcall_0 hp_17 htr_18 hsa_19
  let rt7 := rt6
  let rt9 := rt7
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_Handle___init___wp.2.2.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 rt13 rt15 rt16 arg4 arg0 arg3 arg1 arg2 a8 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a10 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_cancelled" (a6)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (a6) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_callback" (a10)) →
    (a10 = .none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_source_traceback" (a12)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (a12) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt k_1 arg0 a2 a4 a6 a10 a12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 htr_5 hga_6 hp_7 hga_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := { rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_Handle__repr_info_wp.2.2.2.2.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt8 rt9 rt11 rt14 k_1 arg0 a2 a4 a6 a10 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_9)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_TimerHandle___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_TimerHandle___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt23 : Rt) (rt25 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (a14 : Val) (m18 : Val) (a21 : Val) (fmt22 : Val) (call24 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_TimerHandle__repr_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "_repr_info" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (arg0) "_cancelled" (a14)) →
    (ConcreteTruthy (rt12) (a14) true) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt12) (call11) "insert" (m18)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_when" (a21)) →
    (∀ sv, (a21) ≠ .str sv) →
    (ConcreteExtFormat ext (a21) (.null) (rt12) (rt23) (fmt22)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [Val.int 2, .str (String.join (([Val.str "when=", fmt22] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call11) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt6 rt8 rt12 rt23 rt25 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 m18 a21 fmt22 call24 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hp_13 hga_14 htr_15 hp_16 hgm_17 hga_18 hp_19 hfm_20 hcall_2 hp_24
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py_TimerHandle__repr_info_wp.2.1) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt23 rt25 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 m18 .null a21 fmt22 call24 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_local" (a2)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) "_loop" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt3 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hsa_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt18 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (sm5 : Val) (sself6 : Val) (sm8 : Val) (sself9 : Val) (call11 : Val) (a14 : Val) (call17 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a4)) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (some (sm5, sself6))) →
    (ConcreteExtLookupSpecial ext (a4) (specialName 0) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "_cancelled" (a14)) →
    (ConcreteTruthy (rt12) (a14) true) →
    (ConcreteExtCall2 ext (sm5) ((withSelf (sself6) [.none, .none, .none])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt7 rt10 rt12 rt18 cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 a14 call17 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hls_5 hls_6 hcall_0 hp_10 hga_11 htr_12 hcall_1 hp_16
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_wp.2.1) P (concreteOMExt2 P ext) f rt rt3 rt7 rt10 rt12 rt13 rt16 rt18 cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 a14 call17 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt14 : Rt) (k_2 : Val) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__init_event_loop_policy_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "_event_loop_policy" (g11)) →
    (g11 ≠ .none) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt5 rt8 rt10 rt14 k_2 g1 sm3 sself4 sm6 sself7 call9 g11 call13 h0 hc hip hst hown hrec hexc hlg_0 hls_1 hls_2 hcall_0 hp_6 hlg_7 hp_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_events_py__init_event_loop_policy_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt12 rt14 k_2 g1 sm3 sself4 sm6 sself7 call9 g11 call13
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (rt16 : Rt) (rt17 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (a6 : Val) (a9 : Val) (g11 : Val) (a14 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_locks_py_Condition___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_lock" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg1) "locked" (a3)) →
    (ConcreteAttrWrite (rt1) (rt4) (arg0) "locked" (a3)) →
    (ConcreteAttrRead2 (rt4) (arg1) "acquire" (a6)) →
    (ConcreteAttrWrite (rt4) (rt7) (arg0) "acquire" (a6)) →
    (ConcreteAttrRead2 (rt7) (arg1) "release" (a9)) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "release" (a9)) →
    (ConcreteGlobalRead (rt10) f "collections" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "deque" (a14)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_waiters" (call15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt1 rt4 rt7 rt10 rt16 rt17 arg1 arg0 a3 a6 a9 g11 a14 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hga_4 hsa_5 hga_6 hsa_7 hga_8 hsa_9 hlg_10 hga_11 hcall_0 hp_15 hsa_16
  let rt2 := rt1
  let rt5 := rt4
  let rt8 := rt7
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_locks_py_Condition___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt13 rt16 rt17 arg1 arg0 a3 a6 a9 g11 a14 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_locks_py_Condition__notify_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_waiters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_locks_py_Condition__notify_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_locks_py_Lock___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_waiters" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_locked" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt1 rt2 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_locks_py_Lock___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (cf2 : Val) (arg0 : Val) (g4 : Val) (dv6 : Val) (sup8 : Val) (sa10 : Val) (arg1 : Val) (call12 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_buffer_size" (Val.int 0)) →
    (ConcreteGlobalRead (rt3) f "super" (g4)) →
    (cellGet (cf2) (rt3) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (ConcreteExtCall2 ext (g4) ((if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else [])) ([]) (rt7) (rt9) (sup8)) →
    (ConcreteAttrRead2 (rt9) (sup8) "_force_close" (sa10)) →
    (ConcreteExtCall2 ext (sa10) ((withSelf (.null) [arg1])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt3 rt7 rt9 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt9 rt11 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_pending_data_length" (.int (-1)) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt4 cf2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsae_4
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_4)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt14 : Rt) (rt17 : Rt) (k_3 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (a19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__set_socket_extra_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "trsock" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "TransportSocket" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "_extra" (a8)) →
    (ConcreteSetItem (rt6) (rt9) (a8) (.str "socket") (call5)) →
    (ConcreteMethodRead (rt9) (arg1) "getsockname" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (arg0) "_extra" (a16)) →
    (ConcreteSetItem (rt14) (rt17) (a16) (.str "sockname") (call13)) →
    (ConcreteAttrRead2 (rt17) (arg0) "_extra" (a19)) →
    (ConcreteContains (rt17) (a19) (.str "peername") true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt6 rt9 rt14 rt17 k_3 g1 a4 arg1 call5 arg0 a8 m11 call13 a16 a19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hga_8 hsi_9 hgm_10 hcall_1 hp_14 hga_15 hsi_16 hga_17 hct_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt9
  let rt15 := rt14
  let rt18 := rt17
  let rt21 := rt18
  have hw := (PyLean.Bytecode.Wave17p.w17p_Lib_asyncio_proactor_events_py__set_socket_extra_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt10 rt14 rt15 rt17 rt18 rt21 k_3 g1 a4 arg1 call5 arg0 a8 m11 .null call13 a16 a19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_18)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___code)) →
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
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt27 : Rt) (rt29 : Rt) (rt35 : Rt) (rt42 : Rt) (rt49 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (arg0 : Val) (a14 : Val) (a16 : Val) (a20 : Val) (m22 : Val) (g24 : Val) (call26 : Val) (arg2 : Val) (call28 : Val) (a31 : Val) (g32 : Val) (call34 : Val) (a37 : Val) (res38 : Val) (res40 : Val) (a44 : Val) (m46 : Val) (call48 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g7)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead2 (rt10) (arg0) "_address" (a14)) →
    (a14 = .none) →
    (ConcreteAttrRead2 (rt10) (arg0) "_conn_lost" (a16)) →
    (ConcreteTruthy (rt10) (a16) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "_buffer" (a20)) →
    (ConcreteMethodRead (rt10) (a20) "append" (m22)) →
    (ConcreteGlobalRead (rt10) f "bytes" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg1])) ([]) (rt10) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [.ref (rt27).heap.size])) ([]) ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg0) "_buffer_size" (a31)) →
    (ConcreteGlobalRead (rt29) f "len" (g32)) →
    (ConcreteExtCall2 ext (g32) ((withSelf (.null) [arg1])) ([]) (rt29) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrRead2 (rt35) (arg0) "_header_size" (a37)) →
    (ConcreteBinOp2 (rt35) 0 (call34) (a37) (res38)) →
    (ConcreteBinOp2 (rt35) 13 (a31) (res38) (res40)) →
    (ConcreteAttrWrite (rt35) (rt42) (arg0) "_buffer_size" (res40)) →
    (ConcreteAttrRead2 (rt42) (arg0) "_write_fut" (a44)) →
    (a44 ≠ .none) →
    (ConcreteMethodRead (rt42) (arg0) "_maybe_pause_protocol" (m46)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [])) ([]) (rt42) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt10 rt27 rt29 rt35 rt42 rt49 g1 arg1 g3 g5 g7 call9 arg0 a14 a16 a20 m22 g24 call26 arg2 call28 a31 g32 call34 a37 res38 res40 a44 m46 call48 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hga_12 hp_13 hga_14 htr_15 hga_16 hgm_17 hlg_18 hcall_1 hp_22 hcall_2 hp_26 hga_27 hlg_28 hcall_3 hp_32 hga_33 hbo_34 hbo_35 hsa_36 hga_37 hp_38 hgm_39 hcall_4 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt19 := rt18
  let rt21 := rt19
  let rt25 := rt21
  let rt30 := rt29
  let rt33 := rt30
  let rt36 := rt35
  let rt39 := rt36
  let rt41 := rt39
  let rt43 := rt42
  let rt45 := rt43
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_wp.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt25 rt27 rt29 rt30 rt33 rt35 rt36 rt39 rt41 rt42 rt43 rt45 rt49 g1 arg1 g3 g5 g7 call9 arg0 a14 a16 a20 m22 .null g24 call26 arg2 call28 a31 g32 call34 a37 res38 res40 a44 m46 .null call48
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (rt8 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt22 : Rt) (rt23 : Rt) (rt30 : Rt) (rt35 : Rt) (rt36 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (a5 : Val) (call6 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (a25 : Val) (m27 : Val) (call29 : Val) (m32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_queues_py_Queue___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_maxsize" (arg1)) →
    (ConcreteGlobalRead (rt1) f "collections" (g2)) →
    (ConcreteAttrRead2 (rt1) (g2) "deque" (a5)) →
    (ConcreteExtCall2 ext (a5) ((withSelf (.null) [])) ([]) (rt1) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_getters" (call6)) →
    (ConcreteGlobalRead (rt8) f "collections" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "deque" (a12)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_putters" (call13)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_unfinished_tasks" (Val.int 0)) →
    (ConcreteGlobalRead (rt16) f "locks" (g17)) →
    (ConcreteAttrRead2 (rt16) (g17) "Event" (a20)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "_finished" (call21)) →
    (ConcreteAttrRead2 (rt23) (arg0) "_finished" (a25)) →
    (ConcreteMethodRead (rt23) (a25) "set" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "_init" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [arg1])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "_is_shutdown" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt1 rt7 rt8 rt14 rt15 rt16 rt22 rt23 rt30 rt35 rt36 arg1 arg0 g2 a5 call6 g9 a12 call13 g17 a20 call21 a25 m27 call29 m32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hga_4 hcall_0 hp_8 hsa_9 hlg_10 hga_11 hcall_1 hp_15 hsa_16 hsa_17 hlg_18 hga_19 hcall_2 hp_23 hsa_24 hga_25 hgm_26 hcall_3 hp_30 hgm_31 hcall_4 hp_35 hsa_36
  let rt3 := rt1
  let rt4 := rt3
  let rt10 := rt8
  let rt11 := rt10
  let rt18 := rt16
  let rt19 := rt18
  let rt24 := rt23
  let rt26 := rt24
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_queues_py_Queue___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt7 rt8 rt10 rt11 rt14 rt15 rt16 rt18 rt19 rt22 rt23 rt24 rt26 rt30 rt31 rt35 rt36 arg1 arg0 g2 a5 call6 g9 a12 call13 g17 a20 call21 a25 m27 .null call29 m32 .null call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt14 : Rt) (rt19 : Rt) (rt21 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a6 : Val) (fmt7 : Val) (g9 : Val) (call11 : Val) (fmt13 : Val) (m16 : Val) (call18 : Val) (fmt20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_queues_py_Queue___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (call3) "__name__" (a6)) →
    (∀ sv, (a6) ≠ .str sv) →
    (ConcreteExtFormat ext (a6) (.null) (rt4) (rt8) (fmt7)) →
    (ConcreteGlobalRead (rt8) f "id" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtFormat ext (call11) (.str "#x") (rt12) (rt14) (fmt13)) →
    (ConcreteMethodRead (rt14) (arg0) "_format" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (∀ sv, (call18) ≠ .str sv) →
    (ConcreteExtFormat ext (call18) (.null) (rt19) (rt21) (fmt20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.str (String.join (([Val.str "<", fmt7, Val.str " at ", fmt13, Val.str " ", fmt20, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt4 rt8 rt12 rt14 rt19 rt21 g1 arg0 call3 a6 fmt7 g9 call11 fmt13 m16 call18 fmt20 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hga_6 hp_7 hfm_8 hlg_9 hcall_1 hp_13 hfm_14 hgm_15 hcall_2 hp_19 hp_20 hfm_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt8
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_queues_py_Queue___repr___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt15 rt19 rt21 g1 arg0 call3 a6 fmt7 g9 call11 fmt13 m16 .null call18 fmt20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_21)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt14 : Rt) (rt17 : Rt) (rt19 : Rt) (rt24 : Rt) (rt26 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (arg1 : Val) (arg2 : Val) (callkw10 : Val) (sm12 : Val) (sself13 : Val) (sm15 : Val) (sself16 : Val) (call18 : Val) (m21 : Val) (arg0 : Val) (call23 : Val) (call25 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py_run_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "events" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_get_running_loop" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (call5 = .none) →
    (ConcreteGlobalRead (rt6) f "Runner" (g7)) →
    (kwNames (k_2) (rt6) = .ok kw9 (rt6)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1, arg2])) (kw9) (rt6) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw10) (specialName 1) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtLookupSpecial ext (callkw10) (specialName 0) (rt14) (rt17) (some (sm15, sself16))) →
    (ConcreteExtCall2 ext (sm15) ((withSelf (sself16) [])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt19) (call18) "run" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg0])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [.none, .none, .none])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call23) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt6 rt11 rt14 rt17 rt19 rt24 rt26 k_2 g1 a4 call5 g7 arg1 arg2 callkw10 sm12 sself13 sm15 sself16 call18 m21 arg0 call23 call25 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hp_9 hlg_10 hp_11 hcall_1 hp_15 hls_16 hls_17 hcall_2 hp_21 hp_22 hgm_23 hcall_3 hp_27 hcall_4 hp_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_runners_py_run_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt11 rt14 rt17 rt19 rt20 rt24 rt26 k_2 g1 a4 call5 g7 arg1 arg2 callkw10 sm12 sself13 sm15 sself16 call18 m21 .null arg0 call23 call25 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___code)) →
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
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_read_ready_cb" (.none) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt4 cf2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsae_4
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_4)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (a16 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_code)) →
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
    (dv5 ≠ .null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "_call_connection_lost" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_write_ready" (.none)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_read_ready_cb" (.none)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_empty_waiter" (a16)) →
    (a16 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt6 rt8 rt12 rt13 rt14 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a16 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13 hsa_14 hsa_15 hga_16 hp_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_wp.1) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a16 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt15 : Rt) (rt19 : Rt) (rt21 : Rt) (rt25 : Rt) (cf2 : Val) (g3 : Val) (arg1 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (arg0 : Val) (a14 : Val) (g16 : Val) (dv18 : Val) (sup20 : Val) (sa22 : Val) (call24 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "protocols" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "BufferedProtocol" (a8)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1, a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead2 (rt10) (arg0) "_read_ready__get_buffer" (a14)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "_read_ready_cb" (a14)) →
    (ConcreteGlobalRead (rt15) f "super" (g16)) →
    (cellGet (cf2) (rt15) = .ok dv18 rt19) →
    (dv18 ≠ .null) →
    (ConcreteExtCall2 ext (g16) ((if (29 &&& 2 != 0) || (g16 == .cls "super") then [dv18, arg0] else [])) ([]) (rt19) (rt21) (sup20)) →
    (ConcreteAttrRead2 (rt21) (sup20) "set_protocol" (sa22)) →
    (ConcreteExtCall2 ext (sa22) ((withSelf (.null) [arg1])) ([]) (rt21) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt10 rt15 rt19 rt21 rt25 cf2 g3 arg1 g5 a8 call9 arg0 a14 g16 dv18 sup20 sa22 call24 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hga_7 hcall_0 hp_11 htr_12 hga_13 hsa_14 hlg_15 hp_16 hp_17 hcall_1 hga_19 hcall_2 hp_23
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt17 := rt15
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_wp.2.1) P (concreteOMExt2 P ext) f rt rt4 rt6 rt7 rt10 rt12 rt13 rt15 rt17 rt19 rt21 rt23 rt25 cf2 g3 arg1 g5 a8 call9 arg0 a14 g16 dv18 sup20 sa22 call24 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 hp_17 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_protocol_connected" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sock" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "close" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_sock" (.none)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_protocol" (.none)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_loop" (.none)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_server" (a16)) →
    (2 < f.fast.size) →
    (a16 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt11 rt12 rt13 rt14 arg0 a2 a6 m8 call10 a16 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hgm_4 hcall_0 hp_8 hsa_9 hsa_10 hsa_11 hga_12 hp_13 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_wp.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt13 rt14 rt15 arg0 a2 a6 m8 .null call10 a16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 hp_14

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_protocol" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_protocol_connected" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt1 rt2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17q.w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard98_bridge_count : Nat := 75
def shard98_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard98_bridge_thm : shard98_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-98"
    pyFile := "Lib/_ast_unparse.py"
    pyFns := ["libBridgesExt_shard_98"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (49 ok, 26 err; 40 pure, 35 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt98.lean"
    status := .proven
    prop := ``shard98_bridge_spec
    thm := some ``shard98_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt98
