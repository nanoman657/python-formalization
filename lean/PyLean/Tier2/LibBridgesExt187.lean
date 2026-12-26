import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22p
import PyLean.Bytecode.Wave22q
import PyLean.Bytecode.Wave22r

/-!
PyLean.Tier2.LibBridgesExt187 — Auto-generated ConcreteBridgeExt2 Shards (Shard 187, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt187

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestParser_parse_L652_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "expandtabs" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 k_3 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestParser_parse_L652_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt18 : Rt) (rt22 : Rt) (rt26 : Rt) (rt28 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a10 : Val) (a12 : Val) (a16 : Val) (a20 : Val) (a24 : Val) (cv13 : String) (cv17 : String) (cv21 : String) (cv25 : String) (cv27 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTest___repr___L565_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "examples" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 88 (call5) (Val.int 0) (.bool true)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "__class__" (a10)) →
    (ConcreteAttrRead2 (rt6) (a10) "__name__" (a12)) →
    (ConcreteExtStr ext (a12) (rt6) (rt14) (.str cv13)) →
    (ConcreteAttrRead2 (rt14) (arg0) "name" (a16)) →
    (ConcreteExtStr ext (a16) (rt14) (rt18) (.str cv17)) →
    (ConcreteAttrRead2 (rt18) (arg0) "filename" (a20)) →
    (ConcreteExtStr ext (a20) (rt18) (rt22) (.str cv21)) →
    (ConcreteAttrRead2 (rt22) (arg0) "lineno" (a24)) →
    (ConcreteExtStr ext (a24) (rt22) (rt26) (.str cv25)) →
    (ConcreteExtStr ext (.str "no examples") (rt26) (rt28) (.str cv27)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv13, Val.str " ", Val.str cv17, Val.str " from ", Val.str cv21, Val.str ":", Val.str cv25, Val.str " (", Val.str cv27, Val.str ")>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt6 rt14 rt18 rt22 rt26 rt28 g1 arg0 a4 call5 a10 a12 a16 a20 a24 cv13 cv17 cv21 cv25 cv27 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7 hp_8 hga_9 hga_10 hst_11 hga_12 hst_13 hga_14 hst_15 hga_16 hst_17 hst_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt14
  let rt19 := rt18
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTest___repr___L565_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt14 rt15 rt18 rt19 rt22 rt23 rt26 rt28 g1 arg0 a4 call5 a10 a12 a16 a20 a24 cv13 cv17 cv21 cv25 cv27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_17) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_18)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (k_4 : Val) (k_5 : Val) (arg0 : Val) (m2 : Val) (arg2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_OutputChecker_check_output_L1732_code k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_toAscii" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "_toAscii" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call4) (call9) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.bool true) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 rt10 k_4 k_5 arg0 m2 arg2 call4 m7 arg1 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hcm_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_OutputChecker_check_output_L1732_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 k_4 k_5 arg0 m2 .null arg2 call4 m7 .null arg1 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt16 : Rt) (rt23 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (m13 : Val) (call15 : Val) (m20 : Val) (call22 : Val) (sl26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py__strip_exception_details_L350_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "find" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "\n"])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 188 (call8) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt9) (arg0) "find" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.str ":", Val.int 0, call3])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 188 (call15) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt16) (arg0) "rfind" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.str ".", Val.int 0, call3])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 188 (call22) (Val.int 0) (.bool false)) →
    (ConcreteGetItem ({ rt23 with heap := (rt23).heap.push (.slice (Val.int 0) (call3) .none) }) (arg0) (.ref (rt23).heap.size) (sl26)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (sl26) { { rt23 with heap := (rt23).heap.push (.slice (Val.int 0) (call3) .none) } with pyRecursionRemaining := ({ rt23 with heap := (rt23).heap.push (.slice (Val.int 0) (call3) .none) }).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 rt9 rt16 rt23 g1 arg0 call3 m6 call8 m13 call15 m20 call22 sl26 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hcm_14 hgm_15 hcall_2 hp_19 hp_20 hcm_21 hgm_22 hcall_3 hp_26 hp_27 hcm_28 hgi_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt9
  let rt12 := rt10
  let rt17 := rt16
  let rt19 := rt17
  let rt24 := rt23
  let rt27 := { rt24 with heap := (rt24).heap.push (.slice (Val.int 0) (call3) .none) }
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py__strip_exception_details_L350_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt12 rt16 rt17 rt19 rt23 rt24 rt27 g1 arg0 call3 m6 .null call8 m13 .null call15 m20 .null call22 sl26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_29)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (g1 : Val) (res3 : Val) (g7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_set_unittest_reportflags_L2272_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "REPORTING_FLAGS" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg0) (g1) (res3)) →
    (ConcreteCompare 119 (res3) (arg0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_unittest_reportflags" (g7)) →
    (1 < f.fast.size) →
    ((dictSetStr f.globals "_unittest_reportflags" (arg0) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (g7) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt9 arg0 g1 res3 g7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hcm_3 hlg_4 hp_5 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_set_unittest_reportflags_L2272_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt8 rt9 arg0 g1 res3 g7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_decode_L152_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_decode_L152_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt17 : Rt) (k_3 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (res5 : Val) (g9 : Val) (a12 : Val) (res13 : Val) (callkw16 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_decode_b_L100_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteBinOp2 (rt4) 6 (call3) (Val.int 4) (res5)) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (res5) false) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "base64" (g9)) →
    (ConcreteAttrRead2 (rt4) (g9) "b64decode" (a12)) →
    (ConcreteBinOp2 (rt4) 0 (arg0) (.bytes []) (res13)) →
    (kwNames (k_3) (rt4) = .ok kw15 (rt4)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [res13, .bool true])) (kw15) (rt4) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (res5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.ref ({ rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) }).heap.size) { { { rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) }).heap.push (.tuple ([callkw16, .ref (rt17).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) }).heap.push (.tuple ([callkw16, .ref (rt17).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt4 rt17 k_3 g1 arg0 call3 res5 g9 a12 res13 callkw16 kw15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hbo_6 hp_7 htr_8 hp_9 hlg_10 hga_11 hbo_12 hp_13 hcall_1 hp_17 htr_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_decode_b_L100_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt17 rt19 k_3 g1 arg0 call3 res5 g9 a12 res13 callkw16 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt20 : Rt) (arg1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (arg2 : Val) (g8 : Val) (res10 : Val) (call12 : Val) (arg3 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_encode_L204_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteCompare 88 (arg1) (.str "unknown-8bit") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "encode" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt7) f "_cte_encoders" (g8)) →
    (ConcreteBinOp2 (rt7) 26 (g8) (arg2) (res10)) →
    (ConcreteExtCall2 ext (res10) ((withSelf (.null) [call6])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt13) (arg3) false) →
    (ConcreteMethodRead (rt13) (.str "=?{}{}?{}?{}?=") "format" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg1, arg3, arg2, call12])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt7 rt13 rt20 arg1 arg0 m4 call6 arg2 g8 res10 call12 arg3 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hgm_5 hcall_0 hp_9 hp_10 hp_11 hlg_12 hbo_13 hcall_1 hp_17 hp_18 htr_19 hgm_20 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_encode_L204_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 rt13 rt15 rt16 rt20 arg1 arg0 m4 .null call6 arg2 g8 res10 call12 arg3 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_len_b_L141_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "divmod" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_email__encoded_words_py_len_b_L141_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_email__header_value_parser_py_Address_display_name_L335_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 88 (a4) (.str "group") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt arg0 res1 a4 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_email__header_value_parser_py_Address_display_name_L335_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg0 res1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_email__header_value_parser_py_TokenList___init___L138_code)) →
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
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_email__header_value_parser_py_TokenList___init___L138_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_email__header_value_parser_py_TokenList___repr___L145_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str "{}({})") "format" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgme_3
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_email__header_value_parser_py_TokenList___repr___L145_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_3)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt18 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (g13 : Val) (res15 : Val) (call17 : Val) (a22 : Val) (a24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_AddrSpec_addr_spec_L562_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "set" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "local_part" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "len" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call5])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "len" (g11)) →
    (ConcreteGlobalRead (rt10) f "DOT_ATOM_ENDS" (g13)) →
    (ConcreteBinOp2 (rt10) 10 (call5) (g13) (res15)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [res15])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteCompare 148 (call9) (call17) (.bool false)) →
    (ConcreteAttrRead2 (rt18) (arg0) "local_part" (a22)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt18) (arg0) "domain" (a24)) →
    ((a24 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (a22) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 rt10 rt18 g1 arg0 a4 call5 g7 call9 g11 g13 res15 call17 a22 a24 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hlg_13 hlg_14 hbo_15 hcall_2 hp_19 hcm_20 hga_21 hp_22 hga_23 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt19 := rt18
  let rt21 := rt19
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_AddrSpec_addr_spec_L562_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt21 rt23 g1 arg0 a4 call5 g7 call9 g11 g13 res15 call17 a22 a24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) hp_24

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_AddrSpec_domain_L550_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (call3) (Val.int 3) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hcm_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_AddrSpec_domain_L550_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (res7 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_AddrSpec_value_L556_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (call3) (Val.int 3) (.bool true)) →
    (ConcreteBinOp2 (rt4) 26 (arg0) (Val.int 0) (res7)) →
    (ConcreteAttrRead2 (rt4) (res7) "value" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (a10) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt4 g1 arg0 call3 res7 a10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hcm_6 hbo_7 hga_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_AddrSpec_value_L556_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 g1 arg0 call3 res7 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Address_all_mailboxes_L348_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 88 (a4) (.str "mailbox") (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([res7] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([res7] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt arg0 res1 a4 res7 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3 hbo_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Address_all_mailboxes_L348_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt8 arg0 res1 a4 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Address_mailboxes_L340_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 88 (a4) (.str "mailbox") (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([res7] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([res7] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P f rt arg0 res1 a4 res7 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3 hbo_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Address_mailboxes_L340_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt8 arg0 res1 a4 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt18 : Rt) (rt20 : Rt) (cf2 : Val) (m4 : Val) (g6 : Val) (dv8 : Val) (arg0 : Val) (sup10 : Val) (sa12 : Val) (m15 : Val) (call17 : Val) (call19 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_DomainLiteral_domain_L669_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") "join" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g6)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g6) ((if (8 &&& 2 != 0) || (g6 == .cls "super") then [dv8, arg0] else [])) ([]) (rt9) (rt11) (sup10)) →
    (ConcreteAttrRead2 (rt11) (sup10) "value" (sa12)) →
    (ConcreteMethodRead (rt11) (sa12) "split" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt9 rt11 rt18 rt20 cf2 m4 g6 dv8 arg0 sup10 sa12 m15 call17 call19 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hgm_10 hcall_1 hp_14 hcall_2 hp_18
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt3
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_DomainLiteral_domain_L669_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt7 rt9 rt11 rt13 rt14 rt18 rt20 cf2 m4 .null g6 dv8 arg0 sup10 sa12 m15 .null call17 call19 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt18 : Rt) (rt20 : Rt) (cf2 : Val) (m4 : Val) (g6 : Val) (dv8 : Val) (arg0 : Val) (sup10 : Val) (sa12 : Val) (m15 : Val) (call17 : Val) (call19 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Domain_domain_L522_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") "join" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g6)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g6) ((if (8 &&& 2 != 0) || (g6 == .cls "super") then [dv8, arg0] else [])) ([]) (rt9) (rt11) (sup10)) →
    (ConcreteAttrRead2 (rt11) (sup10) "value" (sa12)) →
    (ConcreteMethodRead (rt11) (sa12) "split" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt9 rt11 rt18 rt20 cf2 m4 g6 dv8 arg0 sup10 sa12 m15 call17 call19 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hgm_10 hcall_1 hp_14 hcall_2 hp_18
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt3
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Domain_domain_L522_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt7 rt9 rt11 rt13 rt14 rt18 rt20 cf2 m4 .null g6 dv8 arg0 sup10 sa12 m15 .null call17 call19 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Group_all_mailboxes_L397_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 2) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 119 (a4) (.str "group-list") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt arg0 res1 a4 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Group_all_mailboxes_L397_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg0 res1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Group_mailboxes_L391_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 2) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 119 (a4) (.str "group-list") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt arg0 res1 a4 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Group_mailboxes_L391_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg0 res1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_LocalPart_local_part_L640_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "DOT" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_LocalPart_local_part_L640_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val) (res7 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_LocalPart_value_L633_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 88 (a4) (.str "quoted-string") (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res7) "quoted_value" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (a10) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt arg0 res1 a4 res7 a10 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3 hbo_4 hga_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_LocalPart_value_L633_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt8 rt9 arg0 res1 a4 res7 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Mailbox_display_name_L483_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 88 (a4) (.str "name-addr") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt arg0 res1 a4 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Mailbox_display_name_L483_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg0 res1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Mailbox_route_L496_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 88 (a4) (.str "name-addr") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt arg0 res1 a4 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hga_2 hcm_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Mailbox_route_L496_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg0 res1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_NameAddr_display_name_L412_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 88 (call3) (Val.int 1) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hcm_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_NameAddr_display_name_L412_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (arg2 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Terminal___new___L911_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__new__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg0, arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrWrite (rt12) (rt13) (call11) "token_type" (arg2)) →
    (ConcreteAttrWrite ({ rt13 with heap := (rt13).heap.push (.list ([] : List Val).toArray) }) (rt14) (call11) "defects" (.ref (rt13).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call11) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 rt8 rt12 rt13 rt14 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 arg2 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14 hp_15 hsa_16 hsa_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Terminal___new___L911_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt14 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 arg2 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Terminal___repr___L917_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str "{}({})") "format" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgme_3
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Terminal___repr___L917_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_3)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Terminal__pp_L927_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str "{}{}/{}({}){}") "format" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgme_3
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Terminal__pp_L927_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_3)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (k_2 : Val) (arg0 : Val) (res1 : Val) (a4 : Val) (a8 : Val) (m10 : Val) (call12 : Val) (a17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Value_stripped_value_L740_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a4)) →
    (ConcreteCompare 88 (a4) (.str "cfws") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) "token_type" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "endswith" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [k_2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteAttrRead2 (rt13) (res1) "stripped_value" (a17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (a17) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt13 k_2 arg0 res1 a4 a8 m10 call12 a17 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hp_2 hga_3 hcm_4 hga_5 hgm_6 hcall_0 hp_10 htr_11 hga_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_Value_stripped_value_L740_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt9 rt13 rt15 rt16 k_2 arg0 res1 a4 a8 m10 .null call12 a17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__fold_mime_parameters_L3143_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "params" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 k_6 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__fold_mime_parameters_L3143_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt24 : Rt) (k_2 : Val) (arg1 : Val) (a2 : Val) (a6 : Val) (arg0 : Val) (a10 : Val) (g13 : Val) (callkw16 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (a26 : Val) (res27 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__refold_parse_tree_L2847_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "max_line_length" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "utf8" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "as_ew_allowed" (a10)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (a10) false) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) f "_refold_without_ew" (g13)) →
    (kwNames (k_2) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) = .ok kw15 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, a2, .str "us-ascii", arg1])) (kw15) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrRead2 (rt17) (arg1) "linesep" (a19)) →
    (ConcreteMethodRead (rt17) (a19) "join" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrRead2 (rt24) (arg1) "linesep" (a26)) →
    (ConcreteBinOp2 (rt24) 0 (call23) (a26) (res27)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (res27) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt17 rt24 k_2 arg1 a2 a6 arg0 a10 g13 callkw16 a19 m21 call23 a26 res27 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hp_4 hga_5 htr_6 hp_7 hp_8 hga_9 htr_10 hlg_11 hp_12 hcall_0 hp_16 hga_17 hgm_18 hcall_1 hp_22 hga_23 hbo_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := { rt8 with heap := (rt8).heap.push (.list ([.str ""] : List Val).toArray) }
  let rt12 := rt9
  let rt14 := rt12
  let rt18 := rt17
  let rt20 := rt18
  let rt25 := rt24
  let rt28 := rt25
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__refold_parse_tree_L2847_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt14 rt17 rt18 rt20 rt24 rt25 rt28 k_2 arg1 a2 a6 arg0 a10 g13 callkw16 a19 m21 .null call23 a26 res27 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (k_5 : Val) (k_8 : Val) (k_9 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__refold_with_ew_L2906_code k_5 k_8 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (8 < f.fast.size) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Terminal" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str "", .str "wrap_as_ew_blocked"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "list" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt4 rt8 k_5 k_8 k_9 g1 call3 g5 arg0 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hcall_0 hp_10 hp_11 hlg_12 hcall_1 hp_16 hp_17 htr_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__refold_with_ew_L2906_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 k_5 k_8 k_9 g1 call3 g5 arg0 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__refold_without_ew_L2858_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt4 k_1 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py__refold_without_ew_L2858_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_get_group_L1975_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Group" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_get_group_L1975_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt17 : Rt) (rt19 : Rt) (k_5 : Val) (g1 : Val) (call3 : Val) (arg0 : Val) (a8 : Val) (m10 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_get_group_list_L1938_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "GroupList" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (arg0) false) →
    (ConcreteAttrRead2 (rt4) (call3) "defects" (a8)) →
    (ConcreteMethodRead (rt4) (a8) "append" (m10)) →
    (ConcreteGlobalRead (rt4) f "errors" (g12)) →
    (ConcreteAttrRead2 (rt4) (g12) "InvalidHeaderDefect" (a15)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [.str "end of header before group-list"])) ([]) (rt4) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [call16])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.ref (rt19).heap.size) { { rt19 with heap := (rt19).heap.push (.tuple ([call3, arg0] : List Val).toArray) } with pyRecursionRemaining := ({ rt19 with heap := (rt19).heap.push (.tuple ([call3, arg0] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt4 rt17 rt19 k_5 g1 call3 arg0 a8 m10 g12 a15 call16 call18 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7 hga_8 hgm_9 hlg_10 hga_11 hcall_1 hp_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt9
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_get_group_list_L1938_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt13 rt14 rt17 rt19 k_5 g1 call3 arg0 a8 m10 .null g12 a15 call16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt17 : Rt) (rt19 : Rt) (k_5 : Val) (g1 : Val) (call3 : Val) (arg0 : Val) (a8 : Val) (m10 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_parse_content_transfer_encoding_header_L2789_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ContentTransferEncoding" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (arg0) false) →
    (ConcreteAttrRead2 (rt4) (call3) "defects" (a8)) →
    (ConcreteMethodRead (rt4) (a8) "append" (m10)) →
    (ConcreteGlobalRead (rt4) f "errors" (g12)) →
    (ConcreteAttrRead2 (rt4) (g12) "HeaderMissingRequiredValue" (a15)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [.str "Missing content transfer encoding"])) ([]) (rt4) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [call16])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call3) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt4 rt17 rt19 k_5 g1 call3 arg0 a8 m10 g12 a15 call16 call18 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7 hga_8 hgm_9 hlg_10 hga_11 hcall_1 hp_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt9
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__header_value_parser_py_parse_content_transfer_encoding_header_L2789_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt13 rt14 rt17 rt19 k_5 g1 call3 arg0 a8 m10 .null g12 a15 call16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt15 : Rt) (rt20 : Rt) (rt28 : Rt) (rt37 : Rt) (rt45 : Rt) (arg0 : Val) (m3 : Val) (call5 : Val) (a8 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (m17 : Val) (call19 : Val) (a22 : Val) (g23 : Val) (a26 : Val) (call27 : Val) (m34 : Val) (call36 : Val) (a39 : Val) (g40 : Val) (a43 : Val) (call44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getaddress_L274_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "commentlist" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteMethodRead (rt1) (arg0) "gotonext" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "pos" (a8)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "commentlist" (a10)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "getphraselist" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt15) (arg0) "gotonext" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }) (arg0) "pos" (a22)) →
    (ConcreteGlobalRead ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }) f "len" (g23)) →
    (ConcreteAttrRead2 ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }) (arg0) "field" (a26)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [a26])) ([]) ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteCompare 188 (a22) (call27) (.bool true)) →
    (ConcreteTruthy (rt28) (call14) false) →
    (ConcreteMethodRead (rt28) (arg0) "gotonext" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [])) ([]) (rt28) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteAttrRead2 (rt37) (arg0) "pos" (a39)) →
    (ConcreteGlobalRead (rt37) f "len" (g40)) →
    (ConcreteAttrRead2 (rt37) (arg0) "field" (a43)) →
    (ConcreteExtCall2 ext (g40) ((withSelf (.null) [a43])) ([]) (rt37) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteCompare 18 (a39) (call44) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.ref (rt20).heap.size) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt1 rt6 rt15 rt20 rt28 rt37 rt45 arg0 m3 call5 a8 a10 m12 call14 m17 call19 a22 g23 a26 call27 m34 call36 a39 g40 a43 call44 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hgm_2 hcall_0 hp_6 hga_7 hp_8 hga_9 hp_10 hgm_11 hcall_1 hp_15 hp_16 hgm_17 hcall_2 hp_21 hp_22 hga_23 hlg_24 hga_25 hcall_3 hp_29 hcm_30 htr_31 hgm_32 hcall_4 hp_36 hga_37 hlg_38 hga_39 hcall_5 hp_43 hcm_44
  let rt2 := rt1
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt16 := rt15
  let rt21 := { rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }
  let rt24 := rt21
  let rt25 := rt24
  let rt29 := rt28
  let rt32 := rt29
  let rt33 := rt32
  let rt38 := rt37
  let rt41 := rt38
  let rt42 := rt41
  let rt46 := rt45
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getaddress_L274_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 rt9 rt11 rt15 rt16 rt20 rt21 rt24 rt25 rt28 rt29 rt32 rt33 rt37 rt38 rt41 rt42 rt45 rt46 arg0 m3 .null call5 a8 a10 m12 .null call14 m17 .null call19 a22 g23 a26 call27 m34 .null call36 a39 g40 a43 call44
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_30) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_44)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getaddrlist_L260_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "pos" (a2)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "field" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 18 (a2) (call7) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt8 k_1 arg0 a2 g3 a6 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getaddrlist_L260_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 k_1 arg0 a2 g3 a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt17 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getatom_L475_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "pos" (a2)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (arg0) "field" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 18 (a2) (call7) (.bool false)) →
    (ConcreteGlobalRead (rt8) f "EMPTYSTRING" (g11)) →
    (ConcreteMethodRead (rt8) (g11) "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt8 rt17 arg1 arg0 a2 g3 a6 call7 g11 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hlg_5 hga_6 hcall_0 hp_10 hcm_11 hlg_12 hgm_13 hcall_1 hp_17
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getatom_L475_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt17 arg1 arg0 a2 g3 a6 call7 g11 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getdelimited_L426_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "field" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (a4) (res5)) →
    (ConcreteCompare 119 (res5) (arg1) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt arg0 a2 a4 res5 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hbo_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getdelimited_L426_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 arg0 a2 a4 res5 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getdomain_L403_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "pos" (a2)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "field" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 18 (a2) (call7) (.bool false)) →
    (ConcreteGlobalRead (rt8) f "EMPTYSTRING" (g11)) →
    (ConcreteMethodRead (rt8) (g11) "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt8 rt17 arg0 a2 g3 a6 call7 g11 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hlg_10 hgm_11 hcall_1 hp_15
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getdomain_L403_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt17 arg0 a2 g3 a6 call7 g11 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getrouteaddr_L333_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "field" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (a4) (res5)) →
    (ConcreteCompare 119 (res5) (.str "<") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt arg0 a2 a4 res5 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hbo_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_getrouteaddr_L333_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 arg0 a2 a4 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_gotonext_L246_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "pos" (a2)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "field" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 18 (a2) (call7) (.bool false)) →
    (ConcreteGlobalRead (rt8) f "EMPTYSTRING" (g11)) →
    (ConcreteMethodRead (rt8) (g11) "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt8 rt17 arg0 a2 g3 a6 call7 g11 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hlg_10 hgm_11 hcall_1 hp_15
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__parseaddr_py_AddrlistClass_gotonext_L246_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt17 arg0 a2 g3 a6 call7 g11 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (res6 : Val) (arg1 : Val) (m9 : Val) (call11 : Val) (res13 : Val) (res15 : Val) (res17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22q.w22q_Lib_email__policybase_py__append_doc_L103_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rsplit" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "\n", Val.int 1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteBinOp2 (rt5) 26 (call4) (Val.int 0) (res6)) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg1) "split" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "\n", Val.int 1])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp2 (rt12) 26 (call11) (Val.int 1) (res13)) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt12) 0 (res6) (.str "\n") (res15)) →
    (ConcreteBinOp2 (rt12) 0 (res15) (res13) (res17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (res17) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 res6 arg1 m9 call11 res13 res15 res17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hbo_7 hp_8 hgm_9 hcall_1 hp_13 hbo_14 hp_15 hbo_16 hbo_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22q.w22q_Lib_email__policybase_py__append_doc_L103_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt14 rt16 rt18 arg0 m2 .null call4 res6 arg1 m9 .null call11 res13 res15 res17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt22 : Rt) (rt27 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (m2 : Val) (arg1 : Val) (res4 : Val) (call6 : Val) (g8 : Val) (arg2 : Val) (g10 : Val) (call12 : Val) (m17 : Val) (arg0 : Val) (a20 : Val) (call21 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email__policybase_py_Compat32__fold_L358_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (4 < f.fast.size) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m2)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) 6 (.str "%s: ") (arg1) (res4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res4])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "isinstance" (g8)) →
    (ConcreteGlobalRead (rt7) f "str" (g10)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg2, g10])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) false) →
    (5 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    (ConcreteMethodRead (rt13) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m17)) →
    (ConcreteAttrRead2 (rt13) (arg0) "linesep" (a20)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [a20])) ([]) (rt13) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteMethodRead (rt22) (.str "") "join" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt7 rt13 rt22 rt27 k_1 k_2 k_3 m2 arg1 res4 call6 g8 arg2 g10 call12 m17 arg0 a20 call21 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hbo_5 hcall_0 hp_9 hlg_10 hlg_11 hcall_1 hp_15 htr_16 hp_17 hp_18 hgm_19 hga_20 hcall_2 hp_24 hgm_25 hcall_3 hp_29
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt5 := rt1
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email__policybase_py_Compat32__fold_L358_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt19 rt22 rt23 rt27 k_1 k_2 k_3 m2 .null arg1 res4 call6 g8 arg2 g10 call12 m17 .null arg0 a20 call21 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) hp_17 hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset___init___L239_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "UnicodeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset___init___L239_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset___repr___L283_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "input_charset" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "lower" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset___repr___L283_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (g7 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset__get_encoder_L398_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "header_encoding" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BASE64" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "email" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "base64mime" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (a10) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt arg0 a2 g3 g7 a10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3 hlg_4 hga_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset__get_encoder_L398_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 arg0 a2 g3 g7 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a8 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset_get_body_encoding_L289_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "body_encoding" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SHORTEST" (g3)) →
    (ConcreteCompare 119 (a2) (g3) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "body_encoding" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "QP" (g9)) →
    (ConcreteCompare 88 (a8) (g9) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.str "quoted-printable") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt arg0 a2 g3 a8 g9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3 hga_4 hlg_5 hcm_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset_get_body_encoding_L289_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt10 rt11 arg0 a2 g3 a8 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset_header_encode_lines_L337_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "output_codec" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_Charset_header_encode_lines_L337_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (g1 : Val) (arg0 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py__encode_L188_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UNKNOWN8BIT" (g1)) →
    (ConcreteCompare 88 (arg1) (g1) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "encode" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt9 arg1 g1 arg0 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcm_3 hgm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py__encode_L188_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 arg1 g1 arg0 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (arg2 : Val) (g1 : Val) (arg1 : Val) (arg3 : Val) (g5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_add_charset_L139_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SHORTEST" (g1)) →
    (ConcreteCompare 88 (arg2) (g1) (.bool false)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }) f "CHARSETS" (g5)) →
    (ConcreteSetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }) (rt7) (g5) (arg0) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt7 arg2 g1 arg1 arg3 g5 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcm_5 hlg_6 hsi_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := { rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_charset_py_add_charset_L139_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt7 arg2 g1 arg1 arg3 g5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_7)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_ContentManager__find_set_handler_L40_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_ContentManager__find_set_handler_L40_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_ContentManager_set_content_L31_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get_content_maintype" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_ContentManager_set_content_L31_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt10 : Rt) (rt15 : Rt) (rt22 : Rt) (rt23 : Rt) (rt25 : Rt) (rt26 : Rt) (rt28 : Rt) (rt32 : Rt) (rt37 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_7 : Val) (k_11 : Val) (arg12 : Val) (arg3 : Val) (a3 : Val) (arg0 : Val) (m7 : Val) (arg1 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (a17 : Val) (m19 : Val) (call21 : Val) (fn24 : Val) (fn27 : Val) (arg2 : Val) (call31 : Val) (m34 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py__encode_text_L132_code k_1 k_2 k_3 k_7 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[12]? = some arg12) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg12)) } = rt1) →
    (12 < f.fast.size) →
    (ConcreteAttrRead2 (rt1) (arg3) "max_line_length" (a3)) →
    (ConcreteTruthy (rt1) (a3) true) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt1) (arg0) "encode" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1])) ([]) (rt1) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (call9) "splitlines" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt15) (arg3) "linesep" (a17)) →
    (ConcreteMethodRead (rt15) (a17) "encode" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "ascii"])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call21) (rt22) = .ok () rt23) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt23 with heap := (rt23).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn24 rt25) →
    ((setFuncAttrBody 8 (.ref (rt23).heap.size) (fn24) : RM Unit) (rt25) = .ok () rt26) →
    (6 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) (rt26) = .ok fn27 rt28) →
    (7 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteCompare 88 (arg2) (.str "7bit") (.bool true)) →
    (ConcreteExtCall2 ext (fn27) ((withSelf (.null) [call14])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteMethodRead (rt32) (call31) "decode" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [.str "ascii"])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (11 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.ref (rt37).heap.size) { { rt37 with heap := (rt37).heap.push (.tuple ([arg2, call36] : List Val).toArray) } with pyRecursionRemaining := ({ rt37 with heap := (rt37).heap.push (.tuple ([arg2, call36] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt1 rt10 rt15 rt22 rt23 rt25 rt26 rt28 rt32 rt37 k_1 k_2 k_3 k_7 k_11 arg12 arg3 a3 arg0 m7 arg1 call9 m12 call14 a17 m19 call21 fn24 fn27 arg2 call31 m34 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hga_7 htr_8 hp_9 hgm_10 hcall_0 hp_14 hgm_15 hcall_1 hp_19 hp_20 hga_21 hgm_22 hcall_2 hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 hp_32 hp_33 hcm_34 hcall_3 hp_38 hgm_39 hcall_4 hp_43 hp_44
  let rt2 := rt1
  let rt5 := rt2
  let rt6 := rt5
  let rt11 := rt10
  let rt16 := rt15
  let rt18 := rt16
  let rt29 := rt28
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py__encode_text_L132_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt5 rt6 rt10 rt11 rt15 rt16 rt18 rt22 rt23 rt25 rt26 rt28 rt29 rt32 rt33 rt37 k_1 k_2 k_3 k_7 k_11 arg12 arg3 a3 arg0 m7 .null arg1 call9 m12 .null call14 a17 m19 .null call21 fn24 fn27 arg2 call31 m34 .null call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 hp_32 hp_33 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43 hp_44

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_4 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py__finalize_set_L115_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    ((arg1 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    ((arg4 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt k_4 arg1 arg2 arg3 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py__finalize_set_L115_wp) P (concreteOMExt2 P HostExt2.empty) f rt k_4 arg1 arg2 arg3 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt15 : Rt) (rt20 : Rt) (rt25 : Rt) (rt26 : Rt) (rt30 : Rt) (k_1 : Val) (k_4 : Val) (k_8 : Val) (g1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg9 : Val) (call3 : Val) (arg4 : Val) (g9 : Val) (a12 : Val) (arg1 : Val) (callkw14 : Val) (m17 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (g27 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (call29 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_set_bytes_content_L220_code k_1 k_4 k_8)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_prepare_set" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg2, arg3, arg9])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 88 (arg4) (.str "base64") (.bool false)) →
    (ConcreteCompare 88 (arg4) (.str "quoted-printable") (.bool true)) →
    (ConcreteGlobalRead (rt4) f "binascii" (g9)) →
    (ConcreteAttrRead2 (rt4) (g9) "b2a_qp" (a12)) →
    (kwNames (k_4) (rt4) = .ok kw13 (rt4)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [arg1, .bool false, .bool false, .bool true])) (kw13) (rt4) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt15) (callkw14) "decode" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [.str "ascii"])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt20) (arg0) "set_payload" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [call19])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteSetItem (rt25) (rt26) (arg0) (.str "Content-Transfer-Encoding") (arg4)) →
    (ConcreteGlobalRead (rt26) f "_finalize_set" (g27)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [arg0, arg5, arg6, arg7, arg8])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt4 rt15 rt20 rt25 rt26 rt30 k_1 k_4 k_8 g1 arg0 arg2 arg3 arg9 call3 arg4 g9 a12 arg1 callkw14 m17 call19 m22 call24 g27 arg5 arg6 arg7 arg8 call29 kw13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hcall_0 hp_14 hcm_15 hcm_16 hlg_17 hga_18 hp_19 hcall_1 hp_23 hp_24 hgm_25 hcall_2 hp_29 hp_30 hgm_31 hcall_3 hp_35 hsi_36 hlg_37 hcall_4 hp_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt16 := rt15
  let rt21 := rt20
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_set_bytes_content_L220_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt11 rt15 rt16 rt20 rt21 rt25 rt26 rt28 rt30 k_1 k_4 k_8 g1 arg0 arg2 arg3 arg9 call3 arg4 g9 a12 arg1 callkw14 m17 .null call19 m22 .null call24 g27 arg5 arg6 arg7 arg8 call29 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt15 : Rt) (rt16 : Rt) (rt20 : Rt) (k_10 : Val) (k_11 : Val) (arg2 : Val) (arg3 : Val) (g7 : Val) (arg0 : Val) (arg8 : Val) (call9 : Val) (m12 : Val) (arg1 : Val) (call14 : Val) (g17 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_set_message_content_L187_code k_10 k_11)) →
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
    (ConcreteCompare 88 (arg2) (.str "partial") (.bool false)) →
    (ConcreteCompare 88 (arg2) (.str "rfc822") (.bool true)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_10) (arg3) true) →
    ((arg3 : Val) ≠ Val.none) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_prepare_set" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, .str "message", arg2, arg8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "set_payload" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.ref (rt10).heap.size])) ([]) ({ rt10 with heap := (rt10).heap.push (.list ([arg1] : List Val).toArray) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteSetItem (rt15) (rt16) (arg0) (.str "Content-Transfer-Encoding") (arg3)) →
    (ConcreteGlobalRead (rt16) f "_finalize_set" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg0, arg4, arg5, arg6, arg7])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt10 rt15 rt16 rt20 k_10 k_11 arg2 arg3 g7 arg0 arg8 call9 m12 arg1 call14 g17 arg4 arg5 arg6 arg7 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hcm_9 hcm_10 hct_11 hp_12 hp_13 hlg_14 hcall_0 hp_18 hgm_19 hcall_1 hp_23 hsi_24 hlg_25 hcall_2 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt10
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_set_message_content_L187_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt11 rt15 rt16 rt18 rt20 k_10 k_11 arg2 arg3 g7 arg0 arg8 call9 m12 .null arg1 call14 g17 arg4 arg5 arg6 arg7 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_set_text_content_L172_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_prepare_set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_contentmanager_py_set_text_content_L172_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_errors_py_HeaderDefect___init___L88_code)) →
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
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_errors_py_HeaderDefect___init___L88_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_errors_py_NonPrintableDefect___init___L100_code)) →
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
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_errors_py_NonPrintableDefect___init___L100_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (k_1 : Val) (g1 : Val) (callkw4 : Val) (arg0 : Val) (g7 : Val) (call9 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_BufferedSubFile___init___L54_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StringIO" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str ""])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_partial" (callkw4)) →
    (ConcreteGlobalRead (rt6) f "deque" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_lines" (call9)) →
    (ConcreteAttrWrite ({ rt11 with heap := (rt11).heap.push (.list ([] : List Val).toArray) }) (rt12) (arg0) "_eofstack" (.ref (rt11).heap.size)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_closed" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt5 rt6 rt10 rt11 rt12 rt13 k_1 g1 callkw4 arg0 g7 call9 kw3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hcall_0 hp_6 hsa_7 hlg_8 hcall_1 hp_12 hsa_13 hsa_14 hsa_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_BufferedSubFile___init___L54_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt6 rt8 rt10 rt11 rt12 rt13 k_1 g1 callkw4 arg0 g7 call9 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_BufferedSubFile___next___L129_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call4) (.str "") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hcm_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_BufferedSubFile___next___L129_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt17 : Rt) (rt19 : Rt) (rt26 : Rt) (rt33 : Rt) (rt34 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (a12 : Val) (m14 : Val) (call16 : Val) (call18 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (a28 : Val) (m30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_BufferedSubFile_close_L71_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_partial" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "seek" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "pushlines" (m9)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_partial" (a12)) →
    (ConcreteMethodRead (rt7) (a12) "readlines" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt7) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [call16])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg0) "_partial" (a21)) →
    (ConcreteMethodRead (rt19) (a21) "seek" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [Val.int 0])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteAttrRead2 (rt26) (arg0) "_partial" (a28)) →
    (ConcreteMethodRead (rt26) (a28) "truncate" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "_closed" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt7 rt17 rt19 rt26 rt33 rt34 arg0 a2 m4 call6 m9 a12 m14 call16 call18 a21 m23 call25 a28 m30 call32 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hgm_7 hga_8 hgm_9 hcall_1 hp_13 hcall_2 hp_17 hga_18 hgm_19 hcall_3 hp_23 hga_24 hgm_25 hcall_4 hp_29 hsa_30
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt20 := rt19
  let rt22 := rt20
  let rt27 := rt26
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_BufferedSubFile_close_L71_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt13 rt17 rt19 rt20 rt22 rt26 rt27 rt29 rt33 rt34 arg0 a2 m4 .null call6 m9 .null a12 m14 .null call16 call18 a21 m23 .null call25 a28 m30 .null call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt24 : Rt) (rt25 : Rt) (rt26 : Rt) (k_0 : Val) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val) (a11 : Val) (a15 : Val) (a19 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_FeedParser__new_message_L197_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_old_style_factory" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_factory" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "_cur" (a11)) →
    (ConcreteTruthy (rt9) (a11) false) →
    (ConcreteAttrRead2 (rt9) (arg0) "_msgstack" (a15)) →
    (ConcreteTruthy (rt9) (a15) false) →
    (ConcreteAttrRead2 (rt9) (arg0) "_msgstack" (a19)) →
    (ConcreteMethodRead (rt9) (a19) "append" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [call8])) ([]) (rt9) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "_cur" (call8)) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "_last" (call8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt9 rt24 rt25 rt26 k_0 arg0 a2 m6 call8 a11 a15 a19 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 htr_10 hga_11 htr_12 hga_13 hgm_14 hcall_1 hp_18 hsa_19 hsa_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt9
  let rt13 := rt10
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_FeedParser__new_message_L197_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt10 rt13 rt14 rt17 rt18 rt20 rt24 rt25 rt26 k_0 arg0 a2 m6 .null call8 a11 a15 a19 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_FeedParser__parse_headers_L472_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "enumerate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_FeedParser__parse_headers_L472_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (rt26 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (a19 : Val) (m23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_FeedParser_close_L184_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_input" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "close" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "_call_parse" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (arg0) "_pop_message" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt17) (arg0) "_msgstack" (a19)) →
    (ConcreteTruthy (rt17) (a19) false) →
    (ConcreteMethodRead (rt17) (call16) "get_content_maintype" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [])) ([]) (rt17) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteCompare 88 (call25) (.str "multipart") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call16) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt7 rt12 rt17 rt26 arg0 a2 m4 call6 m9 call11 m14 call16 a19 m23 call25 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hgm_12 hcall_2 hp_16 hp_17 hga_18 htr_19 hgm_20 hcall_3 hp_24 hcm_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt13 := rt12
  let rt18 := rt17
  let rt21 := rt18
  let rt22 := rt21
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_feedparser_py_FeedParser_close_L184_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt12 rt13 rt17 rt18 rt21 rt22 rt26 rt27 arg0 a2 m4 .null call6 m9 .null call11 m14 .null call16 a19 m23 .null call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt17 : Rt) (rt22 : Rt) (rt28 : Rt) (rt30 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (m14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (g23 : Val) (arg0 : Val) (res25 : Val) (call27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__dispatch_L206_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "get_content_maintype" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg1) "get_content_subtype" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "UNDERSCORE" (g11)) →
    (ConcreteMethodRead (rt10) (g11) "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref (rt10).heap.size])) ([]) ({ rt10 with heap := (rt10).heap.push (.tuple ([call4, call9] : List Val).toArray) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (call16) "replace" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "-", .str "_"])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "getattr" (g23)) →
    (ConcreteBinOp2 (rt22) 0 (.str "_handle_") (call21) (res25)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg0, res25, .none])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call27 : Val) ≠ Val.none) →
    (ConcreteExtCall2 ext (call27) ((withSelf (.null) [arg1])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt5 rt10 rt17 rt22 rt28 rt30 arg1 m2 call4 m7 call9 g11 m14 call16 m19 call21 g23 arg0 res25 call27 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hlg_14 hgm_15 hcall_2 hp_19 hgm_20 hcall_3 hp_24 hp_25 hlg_26 hbo_27 hcall_4 hp_31 hp_32 hp_33 hcall_5 hp_37
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt13 := rt12
  let rt18 := rt17
  let rt24 := rt22
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__dispatch_L206_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt13 rt17 rt18 rt22 rt24 rt26 rt28 rt30 arg1 m2 .null call4 m7 .null call9 g11 m14 .null call16 m19 .null call21 g23 arg0 res25 call27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 hp_32 hp_33 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt18 : Rt) (rt25 : Rt) (rt32 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (arg1 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (m22 : Val) (call24 : Val) (a27 : Val) (m29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_message_L359_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_new_buffer" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "clone" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [call4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (arg1) "_payload" (a12)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "isinstance" (g13)) →
    (ConcreteGlobalRead (rt10) f "list" (g15)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [a12, g15])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteMethodRead (rt18) (arg0) "_encode" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [a12])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt25) (arg0) "_fp" (a27)) →
    (ConcreteMethodRead (rt25) (a27) "write" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [call24])) ([]) (rt25) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt5 rt10 rt18 rt25 rt32 k_1 arg0 m2 call4 m7 call9 arg1 a12 g13 g15 call17 m22 call24 a27 m29 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hga_14 hp_15 hlg_16 hlg_17 hcall_2 hp_21 htr_22 hgm_23 hcall_3 hp_27 hp_28 hga_29 hgm_30 hcall_4 hp_34
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt20 := rt18
  let rt21 := rt20
  let rt26 := rt25
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_message_L359_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt14 rt16 rt18 rt20 rt21 rt25 rt26 rt28 rt32 k_1 arg0 m2 .null call4 m7 .null call9 arg1 a12 g13 g15 call17 m22 .null call24 a27 m29 .null call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_message_delivery_status_L338_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg1) "get_payload" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_message_delivery_status_L338_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt18 : Rt) (k_1 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (g8 : Val) (call10 : Val) (arg0 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_multipart_L269_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg1) "get_payload" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call4 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt5) f "isinstance" (g6)) →
    (ConcreteGlobalRead (rt5) f "str" (g8)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4, g8])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteMethodRead (rt11) (arg0) "write" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [call4])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt5 rt11 rt18 k_1 arg1 m2 call4 g6 g8 call10 arg0 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hp_9 hlg_10 hlg_11 hcall_1 hp_15 htr_16 hgm_17 hcall_2 hp_21
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_multipart_L269_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt14 rt18 k_1 arg1 m2 .null call4 g6 g8 call10 arg0 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (callkw7 : Val) (m11 : Val) (arg1 : Val) (call13 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_multipart_signed_L327_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "policy" (a2)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "clone" (m4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 0])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "policy" (callkw7)) →
    (ConcreteMethodRead (rt9) (arg0) "_handle_multipart" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "policy" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt8 rt9 rt14 rt15 k_1 arg0 a2 m4 callkw7 m11 arg1 call13 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hgm_4 hp_5 hcall_0 hp_9 hsa_10 hgm_11 hcall_1 hp_15 hsa_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__handle_multipart_signed_L327_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt8 rt9 rt10 rt14 rt15 k_1 arg0 a2 m4 .null callkw7 m11 .null arg1 call13 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (g11 : Val) (res13 : Val) (res15 : Val) (res17 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__make_boundary_L385_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "random" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "randrange" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "maxsize" (a8)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_fmt" (g11)) →
    (ConcreteBinOp2 (rt10) 6 (g11) (call9) (res13)) →
    (ConcreteBinOp2 (rt10) 0 (.str "===============") (res13) (res15)) →
    (ConcreteBinOp2 (rt10) 0 (res15) (.str "==") (res17)) →
    (3 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (res17) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt10 g1 a4 g5 a8 call9 g11 res13 res15 res17 arg1 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hga_4 hcall_0 hp_8 hp_9 hlg_10 hbo_11 hbo_12 hbo_13 hp_14 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__make_boundary_L385_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt18 g1 a4 g5 a8 call9 g11 res13 res15 res17 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 hp_15

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt8 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (rt18 : Rt) (rt24 : Rt) (rt26 : Rt) (rt36 : Rt) (rt38 : Rt) (arg0 : Val) (a2 : Val) (m5 : Val) (call7 : Val) (m11 : Val) (arg1 : Val) (call13 : Val) (a17 : Val) (g21 : Val) (call23 : Val) (call25 : Val) (a28 : Val) (m30 : Val) (m33 : Val) (call35 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__write_L167_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fp" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_munge_cte" (.none)) →
    (ConcreteMethodRead (rt3) (arg0) "_new_buffer" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) (rt3) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_fp" (call7)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt9) (arg0) "_dispatch" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_fp" (a2)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_munge_cte" (a17)) →
    (4 < f.fast.size) →
    (ConcreteExtDelAttr ext (arg0) "_munge_cte" (rt15) (rt18)) →
    (ConcreteTruthy (rt18) (a17) false) →
    (ConcreteGlobalRead (rt18) f "getattr" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [arg1, .str "_write_headers", .none])) ([]) (rt18) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call23 : Val) ≠ Val.none) →
    (ConcreteExtCall2 ext (call23) ((withSelf (.null) [arg0])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteAttrRead2 (rt26) (arg0) "_fp" (a28)) →
    (ConcreteMethodRead (rt26) (a28) "write" (m30)) →
    (ConcreteMethodRead (rt26) (call7) "getvalue" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt26) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [call35])) ([]) (rt36) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 54) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt3 rt8 rt9 rt14 rt15 rt18 rt24 rt26 rt36 rt38 arg0 a2 m5 call7 m11 arg1 call13 a17 g21 call23 call25 a28 m30 m33 call35 call37 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hsa_4 hgm_5 hcall_0 hp_9 hsa_10 hp_11 hgm_12 hcall_1 hp_16 hsa_17 hga_18 hp_19 hda_20 htr_21 hlg_22 hcall_2 hp_26 hp_27 hp_28 hcall_3 hp_32 hga_33 hgm_34 hgm_35 hcall_4 hp_39 hcall_5 hp_43
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  let rt10 := rt9
  let rt16 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt27 := rt26
  let rt29 := rt27
  let rt32 := rt29
  have hw := (PyLean.Bytecode.Wave22r.w22r_Lib_email_generator_py_Generator__write_L167_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 rt9 rt10 rt14 rt15 rt16 rt18 rt20 rt22 rt24 rt26 rt27 rt29 rt32 rt36 rt38 arg0 a2 m5 .null call7 m11 .null arg1 call13 a17 g21 call23 call25 a28 m30 .null m33 .null call35 call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27 hp_28 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard187_bridge_count : Nat := 75
def shard187_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard187_bridge_thm : shard187_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-187"
    pyFile := "Lib/doctest.py"
    pyFns := ["libBridgesExt_shard_187"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (56 ok, 19 err; 34 pure, 41 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt187.lean"
    status := .proven
    prop := ``shard187_bridge_spec
    thm := some ``shard187_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt187
