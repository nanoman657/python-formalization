import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave17d
import PyLean.Bytecode.Wave17e
import PyLean.Bytecode.Wave17f
import PyLean.Bytecode.Wave17g
import PyLean.Bytecode.Wave17h

/-!
PyLean.Tier2.LibBridgesExt39 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 39, 47 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt39

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_base64mime_py_body_encode_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt k_1 k_3 arg0 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_base64mime_py_body_encode_wp.2.1) P (concreteOM P) f rt rt2 k_1 k_3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt15 : Rt) (rt17 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (m12 : Val) (call14 : Val) (call16 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_feedparser_py_BytesFeedParser_feed_code)) →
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
    (ConcreteExtCall ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "feed" (sa9)) →
    (ConcreteMethodRead (rt8) (arg1) "decode" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [.str "ascii", .str "surrogateescape"])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [call14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt6 rt8 rt15 rt17 cf2 g3 dv5 arg0 sup7 sa9 arg1 m12 call14 call16 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hgm_10 hcall_1 hp_14 hcall_2 hp_18
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_feedparser_py_BytesFeedParser_feed_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt11 rt15 rt17 cf2 g3 dv5 arg0 sup7 sa9 arg1 m12 .null call14 call16 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_Header__nonctext_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "isspace" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 k_1 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_header_py_Header__nonctext_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_1 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt16 : Rt) (rt22 : Rt) (rt24 : Rt) (rt26 : Rt) (rt37 : Rt) (rt43 : Rt) (k_6 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (arg0 : Val) (a14 : Val) (call15 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (call23 : Val) (call25 : Val) (a28 : Val) (m32 : Val) (a35 : Val) (call36 : Val) (m39 : Val) (arg1 : Val) (callkw42 : Val) (kw41 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_headerregistry_py_BaseHeader_fold_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "parser" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Header" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "parser" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "HeaderLabel" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "parser" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "ValueTerminal" (a12)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a14)) →
    (ConcreteExtCall ext (a12) ((withSelf (.null) [a14, .str "header-name"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "parser" (g17)) →
    (ConcreteAttrRead (rt16) (g17) "ValueTerminal" (a20)) →
    (ConcreteExtCall ext (a20) ((withSelf (.null) [.str ":", .str "header-sep"])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall ext (a8) ((withSelf (.null) [.ref (rt22).heap.size])) ([]) ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) }) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.ref (rt24).heap.size])) ([]) ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead (rt26) (arg0) "_parse_tree" (a28)) →
    (ConcreteTruthy (rt26) (a28) false) →
    (ConcreteMethodRead (rt26) (call25) "append" (m32)) →
    (ConcreteAttrRead (rt26) (arg0) "_parse_tree" (a35)) →
    (ConcreteExtCall ext (m32) ((withSelf (.null) [a35])) ([]) (rt26) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteMethodRead (rt37) (call25) "fold" (m39)) →
    (kwNames (k_6) (rt37) = .ok kw41 (rt37)) →
    (ConcreteExtCall ext (m39) ((withSelf (.null) [arg1])) (kw41) (rt37) (rt43) (callkw42)) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 42) f none rt = .ok (callkw42) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt16 rt22 rt24 rt26 rt37 rt43 k_6 g1 a4 g5 a8 g9 a12 arg0 a14 call15 g17 a20 call21 call23 call25 a28 m32 a35 call36 m39 arg1 callkw42 kw41 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hga_7 hga_8 hcall_0 hp_12 hlg_13 hga_14 hcall_1 hp_18 hcall_2 hp_22 hcall_3 hp_26 hp_27 hga_28 htr_29 hgm_30 hga_31 hcall_4 hp_35 hgm_36 hp_37 hcall_5 hp_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt18 := rt16
  let rt19 := rt18
  let rt27 := rt26
  let rt30 := rt27
  let rt31 := rt30
  let rt34 := rt31
  let rt38 := rt37
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_headerregistry_py_BaseHeader_fold_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt16 rt18 rt19 rt22 rt24 rt26 rt27 rt30 rt31 rt34 rt37 rt38 rt43 k_6 g1 a4 g5 a8 g9 a12 arg0 a14 call15 g17 a20 call21 call23 call25 a28 m32 .null a35 call36 m39 .null arg1 callkw42 kw41
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_31) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_36) hp_37 (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_41

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt21 : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (a11 : Val) (m13 : Val) (a16 : Val) (m18 : Val) (arg2 : Val) (call20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17d.w17d_Lib_email_message_py_Message___setitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "policy" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "header_max_count" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteAttrRead (rt7) (arg0) "_headers" (a11)) →
    (ConcreteMethodRead (rt7) (a11) "append" (m13)) →
    (ConcreteAttrRead (rt7) (arg0) "policy" (a16)) →
    (ConcreteMethodRead (rt7) (a16) "header_store_parse" (m18)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [arg1, arg2])) ([]) (rt7) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [call20])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt7 rt21 rt23 arg0 a2 m4 arg1 call6 a11 m13 a16 m18 arg2 call20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 htr_10 hga_11 hgm_12 hga_13 hgm_14 hcall_1 hp_18 hcall_2 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave17d.w17d_Lib_email_message_py_Message___setitem___wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt15 rt17 rt21 rt23 arg0 a2 m4 .null arg1 call6 a11 m13 .null a16 m18 .null arg2 call20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (a16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_ast_py_get_docstring_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "AsyncFunctionDef" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "FunctionDef" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ClassDef" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Module" (g9)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7, g9] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteAttrRead (rt12) (arg0) "body" (a16)) →
    (ConcreteTruthy (rt12) (a16) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt12 g1 arg0 g3 g5 g7 g9 call11 a16 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hga_11 htr_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_ast_py_get_docstring_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 g1 arg0 g3 g5 g7 g9 call11 a16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt20 : Rt) (k_3 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_ast_py_literal_eval_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "Expression" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "_convert_literal" (g17)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [arg0])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt14 rt20 k_3 g1 arg0 g3 call5 g9 g11 call13 g17 call19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14 hlg_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_ast_py_literal_eval_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 k_3 g1 arg0 g3 call5 g9 g11 call13 g17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_dataclasses_py__update_func_cell_for__class___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_dataclasses_py__update_func_cell_for__class___wp.1) P (concreteOM P) f rt arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (arg3 : Val) (arg2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_email_message_py_MIMEPart_as_string_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (arg3 ≠ .none) →
    (3 < f.fast.size) →
    (arg2 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((if (13 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "as_string" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 arg3 arg2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hp_11 hp_12 hcall_0 hga_14 hcall_1 hp_18
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_email_message_py_MIMEPart_as_string_wp.2.2.2.2.2.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 arg3 arg2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 hp_12 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (rt23 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (callkw8 : Val) (arg2 : Val) (arg1 : Val) (m13 : Val) (call15 : Val) (m20 : Val) (call22 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_email_parser_py_Parser_parse_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "FeedParser" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_class" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "policy" (a6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, a6])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt9) (arg2) false) →
    (ConcreteMethodRead (rt9) (arg1) "read" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [.int (8192)])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt16) (call15) false) →
    (ConcreteMethodRead (rt16) (callkw8) "close" (m20)) →
    (ConcreteExtCall ext (m20) ((withSelf (.null) [])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt9 rt16 rt23 k_1 g1 arg0 a4 a6 callkw8 arg2 arg1 m13 call15 m20 call22 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hga_5 hp_6 hcall_0 hp_10 hp_11 htr_12 hgm_13 hcall_1 hp_17 hp_18 htr_19 hgm_20 hcall_2 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt18 := rt16
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_email_parser_py_Parser_parse_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 rt11 rt12 rt16 rt18 rt19 rt23 k_1 g1 arg0 a4 a6 callkw8 arg2 arg1 m13 .null call15 m20 .null call22 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_24

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (rt19 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (a5 : Val) (cmp6 : Val) (callkw9 : Val) (a12 : Val) (m16 : Val) (call18 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_email_policy_py_EmailPolicy_fold_binary_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fold" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cte_type" (a5)) →
    (ConcreteCompare 72 ((a5)) ((.str "7bit")) (cmp6)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw8 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg2, cmp6])) (kw8) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead (rt10) (arg0) "utf8" (a12)) →
    (ConcreteTruthy (rt10) (a12) true) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt10) (callkw9) "encode" (m16)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [.str "utf8", .str "surrogateescape"])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 26) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt10 rt19 k_2 arg0 m2 arg1 arg2 a5 cmp6 callkw9 a12 m16 call18 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hga_4 hcm_5 hp_6 hcall_0 hp_10 hp_11 hga_12 htr_13 hp_14 hgm_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt4
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_email_policy_py_EmailPolicy_fold_binary_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt10 rt11 rt14 rt15 rt19 k_2 arg0 m2 .null arg1 arg2 a5 cmp6 callkw9 a12 m16 .null call18 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_19

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py__has_surrogates_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "encode" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.bool false) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py__has_surrogates_wp.1) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (arg1 : Val) (callkw11 : Val) (arg2 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py_encode_rfc2231_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "urllib" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "parse" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "quote" (m6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw10 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0, .str "", arg1])) (kw10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (0 < f.fast.size) →
    (arg1 = .none) →
    (arg2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (callkw11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt12 k_2 g1 a4 m6 arg0 arg1 callkw11 arg2 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hgm_5 htr_6 hp_7 hcall_0 hp_11 hp_12 hp_13 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py_encode_rfc2231_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 rt12 k_2 g1 a4 m6 .null arg0 arg1 callkw11 arg2 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 hp_12 hp_13 hp_14

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt15 : Rt) (rt23 : Rt) (k_1 : Val) (arg0 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (g8 : Val) (a11 : Val) (a13 : Val) (call14 : Val) (arg1 : Val) (arg2 : Val) (g20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py_formatdate_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg0 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "datetime" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "datetime" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "fromtimestamp" (m6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "datetime" (g8)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g8) "timezone" (a11)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a11) "utc" (a13)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0, a13])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt15) (arg1) false) →
    (ConcreteTruthy (rt15) (arg2) true) →
    (ConcreteGlobalRead (rt15) f "format_datetime" (g20)) →
    (ConcreteExtCall ext (g20) ((withSelf (.null) [call14, arg2])) ([]) (rt15) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt15 rt23 k_1 arg0 g1 a4 m6 g8 a11 a13 call14 arg1 arg2 g20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hgm_6 hlg_7 hga_8 hga_9 hcall_0 hp_13 hp_14 htr_15 htr_16 hlg_17 hcall_1 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  let rt10 := rt9
  let rt12 := rt10
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py_formatdate_wp.2.2.2.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 rt10 rt12 rt15 rt17 rt19 rt21 rt23 k_1 arg0 g1 a4 m6 .null g8 a11 a13 call14 arg1 arg2 g20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_21

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_1 : Val) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py_parseaddr_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_AddressList" (g3)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead (rt6) (call5) "addresslist" (a8)) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt6) (a8) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (k_1) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 k_1 arg1 g3 arg0 call5 a8 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hcall_0 hp_7 hga_8 hp_9 htr_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_email_utils_py_parseaddr_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt10 k_1 arg1 g3 arg0 call5 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg2 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_enum_py_EnumType__get_mixins__code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Enum" (g5)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt arg2 g3 g5 h0 hc hip hst hown hrec hexc hp_0 htr_1 hlg_2 hlg_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_enum_py_EnumType__get_mixins__wp.2.1) P (concreteOM P) f rt rt2 rt4 rt6 arg2 g3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_pprint_py_PrettyPrinter_pprint_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stream" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_pprint_py_PrettyPrinter_pprint_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a4 : Val) (cmp5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17e.w17e_Lib_pprint_py__safe_key___lt___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "obj" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "obj" (a4)) →
    (ConcreteCompare 2 ((a2)) ((a4)) (cmp5)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (cmp5) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P f rt arg0 a2 arg1 a4 cmp5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17e.w17e_Lib_pprint_py__safe_key___lt___wp.1) P (concreteOM P) f rt rt1 rt3 rt6 arg0 a2 arg1 a4 cmp5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) (fun ctx => concreteOM_evalCompareOp_of_cmp P ctx _ _ _ _ _ hcm_4)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg1 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17f.w17f_Lib_ast_py_get_source_segment_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "end_lineno" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P f rt k_1 arg1 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17f.w17f_Lib_ast_py_get_source_segment_wp.1) P (concreteOM P) f rt rt1 k_1 arg1 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg1 : Val) (arg2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17f.w17f_Lib_symtable_py_SymbolTableFactory___call___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (arg0) "_SymbolTableFactory__memo" (a2)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (a2) "get" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .none])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (call6 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt7 arg1 arg2 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hp_10 hp_11
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17f.w17f_Lib_symtable_py_SymbolTableFactory___call___wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg1 arg2 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (a8 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17f.w17f_Lib_zipimport_py_zipimporter_find_spec_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_module_info" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (call3 ≠ .none) →
    (ConcreteGlobalRead (rt4) f "_bootstrap" (g5)) →
    (ConcreteAttrRead (rt4) (g5) "spec_from_loader" (a8)) →
    (kwNames (k_1) (rt4) = .ok kw9 (rt4)) →
    (ConcreteExtCall ext (a8) ((withSelf (.null) [arg1, arg0, call3])) (kw9) (rt4) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt4 rt11 k_1 k_2 g1 arg0 arg1 call3 g5 a8 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hp_8 hlg_9 hga_10 hp_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17f.w17f_Lib_zipimport_py_zipimporter_find_spec_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 k_1 k_2 g1 arg0 arg1 call3 g5 a8 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt16 : Rt) (rt21 : Rt) (rt29 : Rt) (rt34 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (m18 : Val) (call20 : Val) (res22 : Val) (g24 : Val) (a27 : Val) (call28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17f.w17f_Lib_zipimport_py_zipimporter_get_source_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_module_info" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (call3 ≠ .none) →
    (ConcreteGlobalRead (rt4) f "_get_module_path" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg0, arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt8) (call3) true) →
    (ConcreteGlobalRead (rt8) f "_bootstrap_external" (g11)) →
    (ConcreteAttrRead (rt8) (g11) "_path_join" (a14)) →
    (ConcreteExtCall ext (a14) ((withSelf (.null) [call7, .str "__init__.py"])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt16) (arg0) "_get_files" (m18)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteBinOp (rt21) 26 ((call20)) ((call15)) (res22)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "_get_data" (g24)) →
    (ConcreteAttrRead (rt21) (arg0) "archive" (a27)) →
    (ConcreteExtCall ext (g24) ((withSelf (.null) [a27, res22])) ([]) (rt21) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (call28) "decode" (m31)) →
    (ConcreteExtCall ext (m31) ((withSelf (.null) [])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 39) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 rt8 rt16 rt21 rt29 rt34 k_2 g1 arg0 arg1 call3 g5 call7 g11 a14 call15 m18 call20 res22 g24 a27 call28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hp_8 hlg_9 hcall_1 hp_13 hp_14 htr_15 hlg_16 hga_17 hcall_2 hp_21 hp_22 hgm_23 hcall_3 hp_27 hbo_28 hp_29 hlg_30 hga_31 hcall_4 hp_35 hgm_36 hcall_5 hp_40
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt17 := rt16
  let rt23 := rt21
  let rt25 := rt23
  let rt26 := rt25
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave17f.w17f_Lib_zipimport_py_zipimporter_get_source_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt21 rt23 rt25 rt26 rt29 rt30 rt34 k_2 g1 arg0 arg1 call3 g5 call7 g11 a14 call15 m18 .null call20 res22 g24 a27 call28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_31) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_40

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17f.w17f_Lib_zipimport_py_zipimporter_is_package_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_module_info" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (call3 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt4 k_2 g1 arg0 arg1 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17f.w17f_Lib_zipimport_py_zipimporter_is_package_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 k_2 g1 arg0 arg1 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (k_2 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (a9 : Val) (arg0 : Val) (m11 : Val) (callkw14 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile__find_link_target_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "issym" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (ConcreteAttrRead (rt5) (arg1) "linkname" (a9)) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "_getmember" (m11)) →
    (kwNames (k_2) (rt5) = .ok kw13 (rt5)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [a9, arg1, .bool true])) (kw13) (rt5) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (callkw14 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (callkw14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 rt15 k_2 arg1 m2 call4 a9 arg0 m11 callkw14 kw13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 htr_7 hga_8 hp_9 hp_10 hgm_11 hp_12 hcall_1 hp_16 hp_17 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile__find_link_target_wp.2.2.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt10 rt15 k_2 arg1 m2 .null call4 a9 arg0 m11 .null callkw14 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 hp_10 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) hp_12 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 hp_17 hp_18

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile_close_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile_close_wp.2.1) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt18 : Rt) (rt25 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg1 : Val) (g8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (m22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile_extractfile_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "r"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "isinstance" (g6)) →
    (ConcreteGlobalRead (rt5) f "str" (g8)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [arg1, g8])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt11) (arg1) "isreg" (m15)) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) true) →
    (ConcreteMethodRead (rt18) (arg0) "fileobject" (m22)) →
    (ConcreteExtCall ext (m22) ((withSelf (.null) [arg0, arg1])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt5 rt11 rt18 rt25 arg0 m2 call4 g6 arg1 g8 call10 m15 call17 m22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hlg_7 hlg_8 hcall_1 hp_12 htr_13 hp_14 hgm_15 hcall_2 hp_19 htr_20 hgm_21 hcall_3 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt11
  let rt14 := rt13
  let rt20 := rt18
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile_extractfile_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt14 rt18 rt20 rt21 rt25 arg0 m2 .null call4 g6 arg1 g8 call10 m15 .null call17 m22 .null call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_25

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile_getmember_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getmember" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (call4 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarFile_getmember_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (m2 : Val) (arg2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarInfo__decode_pax_field_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "decode" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg2, .str "strict"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt5 arg1 m2 arg2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_TarInfo__decode_pax_field_wp.1) P (concreteOMExt P ext) f rt rt1 rt5 arg1 m2 .null arg2 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt15 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g7 : Val) (call9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_is_tarfile_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .str "read"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteGlobalRead (rt4) f "open" (g7)) →
    (ConcreteExtCall ext (g7) ((withSelf (.null) [arg0])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt10) (call9) "close" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (.bool true) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt4 rt10 rt15 k_2 g1 arg0 call3 g7 call9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6 hlg_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_tarfile_py_is_tarfile_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 k_2 g1 arg0 call3 g7 call9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt16 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (g7 : Val) (dv9 : Val) (sup11 : Val) (sa13 : Val) (call15 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py_ZipExtFile_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_close_fileobj" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g7)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv9 rt10) →
    (dv9 ≠ .null) →
    (ConcreteExtCall ext (g7) ((if (9 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else [])) ([]) (rt10) (rt12) (sup11)) →
    (ConcreteAttrRead (rt12) (sup11) "close" (sa13)) →
    (ConcreteExtCall ext (sa13) ((withSelf (.null) [])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt10 rt12 rt16 cf2 arg0 a4 g7 dv9 sup11 sa13 call15 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt8 := rt6
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py_ZipExtFile_close_wp.2.2) P (concreteOMExt P ext) f rt rt3 rt6 rt8 rt10 rt12 rt14 rt16 cf2 arg0 a4 g7 dv9 sup11 sa13 call15 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py_ZipFile_close_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fp" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py_ZipFile_close_wp.2.1) P (concreteOM P) f rt rt1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py__check_zipfile_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_EndRecData" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py__check_zipfile_wp.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (rt16 : Rt) (rt21 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (m8 : Val) (call10 : Val) (g12 : Val) (callkw15 : Val) (m18 : Val) (call20 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py_is_zipfile_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .str "read"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteMethodRead (rt4) (arg0) "tell" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "_check_zipfile" (g12)) →
    (kwNames (k_2) (rt11) = .ok kw14 (rt11)) →
    (ConcreteExtCall ext (g12) ((withSelf (.null) [arg0])) (kw14) (rt11) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt16) (arg0) "seek" (m18)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [call10])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 28) f none rt = .ok (callkw15) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt4 rt11 rt16 rt21 k_2 g1 arg0 call3 m8 call10 g12 callkw15 m18 call20 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hcall_1 hp_12 hp_13 hlg_14 hp_15 hcall_2 hp_19 hp_20 hgm_21 hcall_3 hp_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt13 := rt11
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile___init___py_is_zipfile_wp.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt16 rt17 rt21 k_2 g1 arg0 call3 m8 .null call10 g12 callkw15 m18 .null call20 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) hp_15 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_25

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt19 : Rt) (rt21 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (g13 : Val) (m16 : Val) (call18 : Val) (call20 : Val) (res22 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile__path___init___py_CompleteDirs_namelist_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "namelist" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "list" (g13)) →
    (ConcreteMethodRead (rt12) (arg0) "_implied_dirs" (m16)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [call11])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [call18])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteBinOp (rt21) 0 ((call11)) ((call20)) (res22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (res22) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 rt8 rt12 rt19 rt21 cf2 g3 dv5 arg0 sup7 sa9 call11 g13 m16 call18 call20 res22 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hp_13 hlg_14 hgm_15 hcall_2 hp_19 hcall_3 hp_23 hbo_24
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile__path___init___py_CompleteDirs_namelist_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 rt21 rt23 cf2 g3 dv5 arg0 sup7 sa9 call11 g13 m16 .null call18 call20 res22 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_23 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (rt15 : Rt) (rt24 : Rt) (rt28 : Rt) (rt43 : Rt) (rt45 : Rt) (rt47 : Rt) (k_2 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (a8 : Val) (call9 : Val) (g11 : Val) (callkw14 : Val) (g16 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (res25 : Val) (call27 : Val) (a30 : Val) (g31 : Val) (a34 : Val) (g35 : Val) (a38 : Val) (m40 : Val) (call42 : Val) (call44 : Val) (call46 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile__path___init___py_Path_glob_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "re" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "escape" (a6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "at" (a8)) →
    (ConcreteExtCall ext (a6) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "Translator" (g11)) →
    (kwNames (k_2) (rt10) = .ok kw13 (rt10)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [.str "/"])) (kw13) (rt10) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "re" (g16)) →
    (ConcreteAttrRead (rt15) (g16) "compile" (a19)) →
    (ConcreteMethodRead (rt15) (callkw14) "translate" (m21)) →
    (ConcreteExtCall ext (m21) ((withSelf (.null) [arg1])) ([]) (rt15) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteBinOp (rt24) 0 ((call9)) ((call23)) (res25)) →
    (ConcreteExtCall ext (a19) ((withSelf (.null) [res25])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrRead (rt28) (call27) "fullmatch" (a30)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt28) f "map" (g31)) →
    (ConcreteAttrRead (rt28) (arg0) "_next" (a34)) →
    (ConcreteGlobalRead (rt28) f "filter" (g35)) →
    (ConcreteAttrRead (rt28) (arg0) "root" (a38)) →
    (ConcreteMethodRead (rt28) (a38) "namelist" (m40)) →
    (ConcreteExtCall ext (m40) ((withSelf (.null) [])) ([]) (rt28) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteExtCall ext (g35) ((withSelf (.null) [a30, call42])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteExtCall ext (g31) ((withSelf (.null) [a34, call44])) ([]) (rt45) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 39) f none rt = .ok (call46) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt10 rt15 rt24 rt28 rt43 rt45 rt47 k_2 arg1 g3 a6 arg0 a8 call9 g11 callkw14 g16 a19 m21 call23 res25 call27 a30 g31 a34 g35 a38 m40 call42 call44 call46 kw13 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hga_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hp_12 hcall_1 hp_16 hp_17 hlg_18 hga_19 hgm_20 hcall_2 hp_24 hbo_25 hcall_3 hp_29 hga_30 hp_31 hlg_32 hga_33 hlg_34 hga_35 hgm_36 hcall_4 hp_40 hcall_5 hp_44 hcall_6 hp_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt10
  let rt17 := rt15
  let rt18 := rt17
  let rt20 := rt18
  let rt26 := rt24
  let rt29 := rt28
  let rt32 := rt29
  let rt33 := rt32
  let rt36 := rt33
  let rt37 := rt36
  let rt39 := rt37
  have hw := (PyLean.Bytecode.Wave17g.w17g_Lib_zipfile__path___init___py_Path_glob_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt7 rt10 rt12 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt29 rt32 rt33 rt36 rt37 rt39 rt43 rt45 rt47 k_2 arg1 g3 a6 arg0 a8 call9 g11 callkw14 g16 a19 m21 .null call23 res25 call27 a30 g31 a34 g35 a38 m40 .null call42 call44 call46 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_30) hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_40 (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_44 (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_48

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt20 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (call12 : Val) (a15 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_bz2_py_BZ2File_readline_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteMethodRead (rt6) (arg0) "_check_can_read" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead (rt13) (arg0) "_buffer" (a15)) →
    (ConcreteMethodRead (rt13) (a15) "readline" (m17)) →
    (ConcreteExtCall ext (m17) ((withSelf (.null) [arg1])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt6 rt13 rt20 g1 arg1 g3 call5 arg0 m10 call12 a15 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hgm_9 hcall_1 hp_13 hga_14 hgm_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_bz2_py_BZ2File_readline_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt16 rt20 g1 arg1 g3 call5 arg0 m10 .null call12 a15 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt20 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (call12 : Val) (a15 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_bz2_py_BZ2File_readlines_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteMethodRead (rt6) (arg0) "_check_can_read" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead (rt13) (arg0) "_buffer" (a15)) →
    (ConcreteMethodRead (rt13) (a15) "readlines" (m17)) →
    (ConcreteExtCall ext (m17) ((withSelf (.null) [arg1])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 rt13 rt20 g1 arg1 g3 call5 arg0 m10 call12 a15 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hgm_9 hcall_1 hp_13 hga_14 hgm_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_bz2_py_BZ2File_readlines_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt16 rt20 g1 arg1 g3 call5 arg0 m10 .null call12 a15 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt17 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (arg3 : Val) (arg0 : Val) (m14 : Val) (arg2 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_hmac_py_HMAC___init___code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteTruthy (rt8) (arg3) true) →
    (ConcreteMethodRead (rt8) (arg0) "_HMAC__init" (m14)) →
    (ConcreteExtCall ext (m14) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt8 rt17 g1 arg1 g3 g5 call7 arg3 arg0 m14 arg2 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 htr_12 hgm_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_hmac_py_HMAC___init___wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt17 g1 arg1 g3 g5 call7 arg3 arg0 m14 .null arg2 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (g1 : Val) (g5 : Val) (g9 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_hmac_py_digest_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_hashopenssl" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_hmac" (g5)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_compute_digest_fallback" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt12 g1 g5 g9 arg0 arg1 arg2 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 htr_4 hlg_5 htr_6 hlg_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_hmac_py_digest_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 g5 g9 arg0 arg1 arg2 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (call3 : Val) (arg1 : Val) (res7 : Val) (res11 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_locale_py__group_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "localeconv" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt4) (arg1) false) →
    (ConcreteBinOp (rt4) 26 ((call3)) ((.str "thousands_sep")) (res7)) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt4) (arg1) false) →
    (ConcreteBinOp (rt4) 26 ((call3)) ((.str "grouping")) (res11)) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt4) (res11) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 29) f none rt = .ok (.ref (rt4).heap.size) { { rt4 with heap := (rt4).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt4 with heap := (rt4).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt4 g1 call3 arg1 res7 res11 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 htr_8 hbo_9 hp_10 htr_11 hbo_12 hp_13 htr_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_locale_py__group_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 g1 call3 arg1 res7 res11 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (a4 : Val) (a6 : Val) (g9 : Val) (a12 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_locale_py_getpreferredencoding_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "flags" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "warn_default_encoding" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "flags" (a12)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a12) "utf8_mode" (a14)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a14) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 15) f none rt = .ok (.str "utf-8") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt g1 a4 a6 g9 a12 a14 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hga_2 htr_3 hlg_4 hga_5 hga_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_locale_py_getpreferredencoding_wp.2.2.1) P (concreteOM P) f rt rt2 rt3 rt5 rt8 rt10 rt11 rt13 rt16 g1 a4 a6 g9 a12 a14
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_5) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_6) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_7)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_locale_py_setlocale_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_setlocale" (g3)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt6 arg1 g3 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_locale_py_setlocale_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 arg1 g3 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_5 : Val) (k_6 : Val) (arg2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt k_2 k_5 k_6 arg2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 htr_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_mimetypes_py_MimeTypes_add_type_wp.2.1) P (concreteOM P) f rt rt2 rt4 k_2 k_5 k_6 arg2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (rt18 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg0 : Val) (a9 : Val) (res10 : Val) (m13 : Val) (call15 : Val) (call17 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "lower" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "list" (g6)) →
    (ConcreteAttrRead (rt5) (arg0) "types_map_inv" (a9)) →
    (ConcreteBinOp (rt5) 26 ((a9)) ((.bool true)) (res10)) →
    (ConcreteMethodRead (rt5) (res10) "get" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [call4, .ref (rt5).heap.size])) ([]) ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [call15])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt18) (arg2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt5 rt16 rt18 arg1 m2 call4 g6 arg0 a9 res10 m13 call15 call17 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hbo_11 hgm_12 hcall_1 hp_16 hcall_2 hp_20 hp_21 htr_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt16 rt18 rt20 arg1 m2 .null call4 g6 arg0 a9 res10 m13 .null call15 call17 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_22)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_uuid_py_getnode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_node" (g1)) →
    (g1 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_node" (g3)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (g3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P f rt g1 g3 h0 hc hip hst hown hrec hexc hlg_0 hp_1 hlg_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_uuid_py_getnode_wp.2.2.1) P (concreteOM P) f rt rt2 rt4 g1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (rt28 : Rt) (g1 : Val) (m4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (call12 : Val) (g14 : Val) (res16 : Val) (g18 : Val) (res20 : Val) (g22 : Val) (m25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_uuid_py_uuid4_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "from_bytes" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g6) "urandom" (a9)) →
    (ConcreteExtCall ext (a9) ((withSelf (.null) [Val.int 16])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "_RFC_4122_CLEARFLAGS_MASK" (g14)) →
    (ConcreteBinOp (rt13) 14 ((call12)) ((g14)) (res16)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "_RFC_4122_VERSION_4_FLAGS" (g18)) →
    (ConcreteBinOp (rt13) 20 ((res16)) ((g18)) (res20)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "UUID" (g22)) →
    (ConcreteMethodRead (rt13) (g22) "_from_int" (m25)) →
    (ConcreteExtCall ext (m25) ((withSelf (.null) [res20])) ([]) (rt13) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt11 rt13 rt28 g1 m4 g6 a9 call10 call12 g14 res16 g18 res20 g22 m25 call27 h0 hc hip hst hown hrec hexc hlg_0 hgm_1 hlg_2 hga_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 hlg_13 hbo_14 hp_15 hlg_16 hbo_17 hp_18 hlg_19 hgm_20 hcall_2 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt3
  let rt8 := rt7
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_uuid_py_uuid4_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt28 g1 m4 .null g6 a9 call10 call12 g14 res16 g18 res20 g22 m25 .null call27
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_24

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17h.w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (k_3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt k_2 k_3 arg0 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17h.w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_wp.2) P (concreteOM P) f rt rt2 k_2 k_3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, b_46_thm⟩⟩⟩⟩⟩⟩

def shard39_bridge_count : Nat := 47
def shard39_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec))
theorem shard39_bridge_thm : shard39_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, chunk_2_thm⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-39"
    pyFile := "Lib/email/base64mime.py"
    pyFns := ["libBridgesExt_shard_39"]
    statement := "Concrete ObjModel bridges for 47 real Lib functions (12 pure concreteOM, 35 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt39.lean"
    status := .proven
    prop := ``shard39_bridge_spec
    thm := some ``shard39_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt39
