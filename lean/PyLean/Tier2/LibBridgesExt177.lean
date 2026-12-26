import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22bp
import PyLean.Bytecode.Wave22bq
import PyLean.Bytecode.Wave22br

/-!
PyLean.Tier2.LibBridgesExt177 — Auto-generated ConcreteBridgeExt2 Shards (Shard 177, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt177

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py__Call__get_call_arguments_L2699_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py__Call__get_call_arguments_L2699_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_5 : Val) (g1 : Val) (arg2 : Val) (call3 : Val) (arg1 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_suite_py_TestSuite__handleClassSetUp_L142_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, .str "_previousTestClass", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg1) "__class__" (a6)) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (a6) (call3) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt4 k_5 g1 arg2 call3 arg1 a6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hga_8 hp_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_suite_py_TestSuite__handleClassSetUp_L142_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 k_5 g1 arg2 call3 arg1 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg2 : Val) (call4 : Val) (arg1 : Val) (a7 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_suite_py_TestSuite__handleModuleFixture_L196_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_previous_module" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg1) "__class__" (a7)) →
    (ConcreteAttrRead2 (rt5) (a7) "__module__" (a9)) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (a9) (call4) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 arg0 m2 arg2 call4 arg1 a7 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hga_10 hp_11 hcm_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_suite_py_TestSuite__handleModuleFixture_L196_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 arg0 m2 .null arg2 call4 arg1 a7 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_7 : Val) (g1 : Val) (arg2 : Val) (call3 : Val) (arg1 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_suite_py_TestSuite__tearDownPreviousClass_L297_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, .str "_previousTestClass", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg1) "__class__" (a6)) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (a6) (call3) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 k_7 g1 arg2 call3 arg1 a6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hga_8 hp_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_suite_py_TestSuite__tearDownPreviousClass_L297_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 k_7 g1 arg2 call3 arg1 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt10 : Rt) (rt12 : Rt) (rt20 : Rt) (rt22 : Rt) (k_0 : Val) (k_1 : Val) (arg3 : Val) (arg4 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (arg0 : Val) (call9 : Val) (call11 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (call19 : Val) (call21 : Val) (g23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_util_py__common_shorten_repr_L33_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "tuple" (g3)) →
    (ConcreteGlobalRead (rt2) f "map" (g5)) →
    (ConcreteGlobalRead (rt2) f "safe_repr" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [g7, arg0])) ([]) (rt2) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "max" (g13)) →
    (ConcreteGlobalRead (rt12) f "map" (g15)) →
    (ConcreteGlobalRead (rt12) f "len" (g17)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [g17, call11])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "_MAX_LENGTH" (g23)) →
    (ConcreteCompare 58 (call21) (g23) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call11) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt1 rt2 rt10 rt12 rt20 rt22 k_0 k_1 arg3 arg4 g3 g5 g7 arg0 call9 call11 g13 g15 g17 call19 call21 g23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hlg_8 hlg_9 hcall_0 hp_13 hcall_1 hp_17 hp_18 hlg_19 hlg_20 hlg_21 hcall_2 hp_25 hcall_3 hp_29 hp_30 hlg_31 hcm_32
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt24 := rt22
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_util_py__common_shorten_repr_L33_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt25 k_0 k_1 arg3 arg4 g3 g5 g7 arg0 call9 call11 g13 g15 g17 call19 call21 g23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_32)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (arg1 : Val) (res5 : Val) (arg2 : Val) (res7 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_util_py__shorten_L17_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteBinOp2 (rt4) 10 (call3) (arg1) (res5)) →
    (ConcreteBinOp2 (rt4) 10 (res5) (arg2) (res7)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_PLACEHOLDER_LEN" (g9)) →
    (ConcreteCompare 148 (res7) (g9) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt4 g1 arg0 call3 arg1 res5 arg2 res7 g9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hbo_8 hbo_9 hp_10 hlg_11 hcm_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_util_py__shorten_L17_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 g1 arg0 call3 arg1 res5 arg2 res7 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (res13 : Val) (res15 : Val) (g17 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py__ResultBase___getstate___L308_code)) →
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
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__getstate__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt12) 26 (call11) (Val.int 1) (res13)) →
    (ConcreteBinOp2 (rt12) 26 (res13) (.str "_keep_empty") (res15)) →
    (ConcreteGlobalRead (rt12) f "_MISSING_AS_NONE_DEFAULT" (g17)) →
    (ConcreteCompare 88 (res15) (g17) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 res13 res15 g17 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hp_13 hbo_14 hbo_15 hlg_16 hcm_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py__ResultBase___getstate___L308_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 cf2 g3 dv5 arg0 sup7 sa9 call11 res13 res15 g17 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py__ResultBase___replace___L286_code k_1)) →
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
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py__ResultBase___replace___L286_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py__ResultBase__replace_L294_code k_1)) →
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
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py__ResultBase__replace_L294_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py_parse_qs_L859_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "parse_qsl" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 rt5 k_1 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlge_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py_parse_qs_L859_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt12 : Rt) (rt20 : Rt) (k_4 : Val) (k_7 : Val) (k_9 : Val) (arg3 : Val) (arg4 : Val) (arg6 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (g15 : Val) (arg0 : Val) (g17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py_parse_qsl_L902_code k_4 k_7 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt2) (arg6) true) →
    (ConcreteGlobalRead (rt2) f "isinstance" (g5)) →
    (ConcreteGlobalRead (rt2) f "str" (g7)) →
    (ConcreteGlobalRead (rt2) f "bytes" (g9)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg6, .ref (rt2).heap.size])) ([]) ({ rt2 with heap := (rt2).heap.push (.tuple ([g7, g9] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteGlobalRead (rt12) f "isinstance" (g15)) →
    (ConcreteGlobalRead (rt12) f "str" (g17)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0, g17])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) false) →
    ((arg0 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.ref (rt20).heap.size) { { rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt1 rt2 rt12 rt20 k_4 k_7 k_9 arg3 arg4 arg6 g5 g7 g9 call11 g15 arg0 g17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 htr_8 hlg_9 hlg_10 hlg_11 hcall_0 hp_15 htr_16 hlg_17 hlg_18 hcall_1 hp_22 htr_23 hp_24
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py_parse_qsl_L902_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 k_4 k_7 k_9 arg3 arg4 arg6 g5 g7 g9 call11 g15 arg0 g17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) hp_24

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (k_1 : Val) (k_4 : Val) (k_6 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (res10 : Val) (res14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py_unwrap_L1223_code k_1 k_4 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteMethodRead (rt4) (call3) "strip" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteBinOp2 (rt9) 26 (call8) (k_1) (res10)) →
    (ConcreteCompare 88 (res10) (.str "<") (.bool false)) →
    (ConcreteBinOp2 (rt9) 26 (call8) (k_4) (res14)) →
    (ConcreteCompare 88 (res14) (.str "URL:") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt4 rt9 k_1 k_4 k_6 g1 arg0 call3 m6 call8 res10 res14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hp_11 hbo_12 hcm_13 hbo_14 hcm_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt11 := rt9
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_parse_py_unwrap_L1223_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt12 rt15 rt16 k_1 k_4 k_6 g1 arg0 call3 m6 .null call8 res10 res14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg2 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_HTTPErrorProcessor_http_response_L598_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "code" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "msg" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "info" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 200) (a2) (.bool true)) →
    (ConcreteCompare 18 (a2) (.int (300)) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (arg2) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt9 arg2 a2 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hgm_3 hcall_0 hp_7 hp_8 hp_9 hp_10 hcm_11 hcm_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_HTTPErrorProcessor_http_response_L598_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt12 arg2 a2 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (k_7 : Val) (k_8 : Val) (k_9 : Val) (k_10 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_HTTPRedirectHandler_redirect_request_L623_code k_6 k_7 k_8 k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get_method" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 k_6 k_7 k_8 k_9 k_10 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_HTTPRedirectHandler_redirect_request_L623_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 k_7 k_8 k_9 k_10 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_OpenerDirector_add_handler_L406_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 k_7 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_OpenerDirector_add_handler_L406_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_OpenerDirector_error_L514_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (k_5) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 k_5 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_OpenerDirector_error_L514_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_OpenerDirector_open_L470_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_OpenerDirector_open_L470_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_Request_data_L329_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_data" (a2)) →
    (ConcreteCompare 119 (arg1) (a2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P f rt arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_Request_data_L329_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_Request_full_url_L312_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "unwrap" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_Request_full_url_L312_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (arg2 : Val) (a7 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_Request_set_proxy_L358_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "type" (a2)) →
    (ConcreteCompare 88 (a2) (.str "https") (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "type" (arg2)) →
    (ConcreteAttrRead2 (rt5) (arg0) "full_url" (a7)) →
    (ConcreteAttrWrite (rt5) (rt8) (arg0) "selector" (a7)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "host" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt5 rt8 rt9 arg0 a2 arg2 a7 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hcm_4 hsa_5 hga_6 hsa_7 hsa_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_Request_set_proxy_L358_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt6 rt8 rt9 arg0 a2 arg2 a7 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_build_opener_L539_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "OpenerDirector" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_build_opener_L539_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt17 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val) (res7 : Val) (g11 : Val) (m14 : Val) (call16 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_request_host_L269_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "full_url" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "urlparse" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteBinOp2 (rt6) 26 (call5) (Val.int 1) (res7)) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (res7) (.str "") (.bool false)) →
    (ConcreteGlobalRead (rt6) f "_cut_port_re" (g11)) →
    (ConcreteMethodRead (rt6) (g11) "sub" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "", res7, Val.int 1])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt17) (call16) "lower" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt6 rt17 rt22 arg0 a2 g3 call5 res7 g11 m14 call16 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hcall_0 hp_7 hbo_8 hp_9 hcm_10 hlg_11 hgm_12 hcall_1 hp_16 hp_17 hgm_18 hcall_2 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_request_host_L269_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt17 rt18 rt22 arg0 a2 g3 call5 res7 g11 m14 .null call16 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_urlretrieve_L194_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_splittype" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_urllib_request_py_urlretrieve_L194_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (k_1 : Val) (k_3 : Val) (k_5 : Val) (k_7 : Val) (arg3 : Val) (arg1 : Val) (fn4 : Val) (fn7 : Val) (dv10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractDigestAuthHandler_get_algorithm_impls_L1193_code k_1 k_3 k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (arg1) (.str "MD5") (.bool true)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt1) = .ok fn4 rt5) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (fn4) (rt5) = .ok () rt6) →
    ((makeFuncBody P f.globals f.builtins (k_7) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn7 rt8) →
    ((setFuncAttrBody 8 (.ref (rt6).heap.size) (fn7) : RM Unit) (rt8) = .ok () rt9) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt9) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.ref (rt11).heap.size) { { rt11 with heap := (rt11).heap.push (.tuple ([dv10, fn7] : List Val).toArray) } with pyRecursionRemaining := ({ rt11 with heap := (rt11).heap.push (.tuple ([dv10, fn7] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt1 rt5 rt6 rt8 rt9 rt11 k_1 k_3 k_5 k_7 arg3 arg1 fn4 fn7 dv10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11
  let rt2 := rt1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractDigestAuthHandler_get_algorithm_impls_L1193_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt5 rt6 rt8 rt9 rt11 k_1 k_3 k_5 k_7 arg3 arg1 fn4 fn7 dv10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (arg4 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (arg0 : Val) (a7 : Val) (a11 : Val) (res12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractDigestAuthHandler_http_error_auth_reqed_L1088_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) "get" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "retried" (a7)) →
    (ConcreteCompare 148 (a7) (Val.int 5) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "retried" (a11)) →
    (ConcreteBinOp2 (rt5) 13 (a11) (Val.int 1) (res12)) →
    (ConcreteAttrWrite (rt5) (rt14) (arg0) "retried" (res12)) →
    (ConcreteTruthy (rt14) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt5 rt14 arg4 m2 arg1 call4 arg0 a7 a11 res12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hcm_10 hga_11 hbo_12 hsa_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  let rt13 := rt10
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractDigestAuthHandler_http_error_auth_reqed_L1088_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 rt13 rt14 rt16 arg4 m2 .null arg1 call4 arg0 a7 a11 res12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (rt18 : Rt) (g1 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (a11 : Val) (m13 : Val) (call15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractHTTPHandler__get_content_length_L1252_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "http" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "client" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "HTTPConnection" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "_get_content_length" (m8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "data" (a11)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "get_method" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a11, call15])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt16 rt18 g1 a4 a6 m8 arg1 a11 m13 call15 call17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hgm_4 hga_5 hgm_6 hcall_0 hp_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractHTTPHandler__get_content_length_L1252_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt10 rt12 rt16 rt18 g1 a4 a6 m8 .null arg1 a11 m13 .null call15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (k_8 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractHTTPHandler_do_open_L1295_code k_6 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) "host" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 k_6 k_8 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractHTTPHandler_do_open_L1295_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 k_8 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractHTTPHandler_do_request__L1257_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "host" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_AbstractHTTPHandler_do_request__L1257_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt21 : Rt) (rt23 : Rt) (rt25 : Rt) (rt26 : Rt) (rt32 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (g11 : Val) (g13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (call22 : Val) (call24 : Val) (g27 : Val) (a30 : Val) (call31 : Val) (a34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_CacheFTPHandler_check_cache_L1609_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "time" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "soonest" (a8)) →
    (ConcreteCompare 58 (a8) (call5) (.bool false)) →
    (ConcreteGlobalRead (rt6) f "min" (g11)) →
    (ConcreteGlobalRead (rt6) f "list" (g13)) →
    (ConcreteAttrRead2 (rt6) (arg0) "timeout" (a16)) →
    (ConcreteMethodRead (rt6) (a16) "values" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt6) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call20])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "soonest" (call24)) →
    (ConcreteGlobalRead (rt26) f "len" (g27)) →
    (ConcreteAttrRead2 (rt26) (arg0) "cache" (a30)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [a30])) ([]) (rt26) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteAttrRead2 (rt32) (arg0) "max_conns" (a34)) →
    (ConcreteCompare 88 (call31) (a34) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt6 rt21 rt23 rt25 rt26 rt32 g1 a4 call5 arg0 a8 g11 g13 a16 m18 call20 call22 call24 g27 a30 call31 a34 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hga_8 hcm_9 hlg_10 hlg_11 hga_12 hgm_13 hcall_1 hp_17 hcall_2 hp_21 hcall_3 hp_25 hsa_26 hlg_27 hga_28 hcall_4 hp_32 hga_33 hcm_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  let rt28 := rt26
  let rt29 := rt28
  let rt33 := rt32
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_CacheFTPHandler_check_cache_L1609_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt12 rt14 rt15 rt17 rt21 rt23 rt25 rt26 rt28 rt29 rt32 rt33 rt35 g1 a4 call5 arg0 a8 g11 g13 a16 m18 .null call20 call22 call24 g27 a30 call31 a34
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_CacheFTPHandler_clear_cache_L1629_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "cache" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_CacheFTPHandler_clear_cache_L1629_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_DataHandler_data_open_L1636_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "full_url" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_DataHandler_data_open_L1636_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt11 : Rt) (rt17 : Rt) (rt29 : Rt) (rt34 : Rt) (rt44 : Rt) (rt49 : Rt) (rt55 : Rt) (rt57 : Rt) (k_1 : Val) (k_2 : Val) (k_5 : Val) (mod1 : Val) (mod3 : Val) (g5 : Val) (arg1 : Val) (a8 : Val) (callkw10 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (a19 : Val) (a21 : Val) (m23 : Val) (a26 : Val) (callkw28 : Val) (m31 : Val) (call33 : Val) (res35 : Val) (a38 : Val) (res41 : Val) (call43 : Val) (g45 : Val) (callkw48 : Val) (g50 : Val) (g52 : Val) (call54 : Val) (call56 : Val) (kw9 : List String) (kw27 : List String) (kw47 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_FileHandler_open_local_file_L1480_code k_1 k_2 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "email.utils" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "mimetypes" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "url2pathname" (g5)) →
    (ConcreteAttrRead2 (rt4) (arg1) "full_url" (a8)) →
    (kwNames (k_1) (rt4) = .ok kw9 (rt4)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8, .bool true, .bool true])) (kw9) (rt4) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "os" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "stat" (a15)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [callkw10])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt17) (call16) "st_size" (a19)) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt17) (mod1) "utils" (a21)) →
    (ConcreteMethodRead (rt17) (a21) "formatdate" (m23)) →
    (ConcreteAttrRead2 (rt17) (call16) "st_mtime" (a26)) →
    (kwNames (k_2) (rt17) = .ok kw27 (rt17)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [a26, .bool true])) (kw27) (rt17) (rt29) (callkw28)) →
    (rt29.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt29) (mod3) "guess_file_type" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [callkw10])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteBinOp2 (rt34) 26 (call33) (Val.int 0) (res35)) →
    (8 < f.fast.size) →
    (ConcreteAttrRead2 (rt34) (mod1) "message_from_string" (a38)) →
    (ConcreteTruthy (rt34) (res35) true) →
    (ConcreteBinOp2 ({ rt34 with heap := (rt34).heap.push (.tuple ([res35, a19, callkw28] : List Val).toArray) }) 6 (.str "Content-type: %s\nContent-length: %d\nLast-modified: %s\n") (.ref (rt34).heap.size) (res41)) →
    (ConcreteExtCall2 ext (a38) ((withSelf (.null) [res41])) ([]) ({ rt34 with heap := (rt34).heap.push (.tuple ([res35, a19, callkw28] : List Val).toArray) }) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt44) f "pathname2url" (g45)) →
    (kwNames (k_5) (rt44) = .ok kw47 (rt44)) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [callkw10, .bool true])) (kw47) (rt44) (rt49) (callkw48)) →
    (rt49.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt49) f "addinfourl" (g50)) →
    (ConcreteGlobalRead (rt49) f "open" (g52)) →
    (ConcreteExtCall2 ext (g52) ((withSelf (.null) [callkw10, .str "rb"])) ([]) (rt49) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteExtCall2 ext (g50) ((withSelf (.null) [call54, call43, callkw48])) ([]) (rt55) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 71) f none rt = .ok (call56) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt2 rt4 rt11 rt17 rt29 rt34 rt44 rt49 rt55 rt57 k_1 k_2 k_5 mod1 mod3 g5 arg1 a8 callkw10 g12 a15 call16 a19 a21 m23 a26 callkw28 m31 call33 res35 a38 res41 call43 g45 callkw48 g50 g52 call54 call56 kw9 kw27 kw47 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 him_3 hp_4 hlg_5 hga_6 hp_7 hcall_0 hp_11 hp_12 hlg_13 hga_14 hcall_1 hp_18 hp_19 hga_20 hp_21 hga_22 hgm_23 hga_24 hp_25 hcall_2 hp_29 hp_30 hgm_31 hcall_3 hp_35 hbo_36 hp_37 hga_38 htr_39 hbo_40 hcall_4 hp_44 hp_45 hlg_46 hp_47 hcall_5 hp_51 hp_52 hlg_53 hlg_54 hcall_6 hp_58 hcall_7 hp_62
  let rt6 := rt4
  let rt7 := rt6
  let rt13 := rt11
  let rt14 := rt13
  let rt18 := rt17
  let rt20 := rt18
  let rt22 := rt20
  let rt25 := rt22
  let rt30 := rt29
  let rt36 := rt34
  let rt37 := rt36
  let rt40 := rt37
  let rt42 := { rt40 with heap := (rt40).heap.push (.tuple ([res35, a19, callkw28] : List Val).toArray) }
  let rt46 := rt44
  let rt51 := rt49
  let rt53 := rt51
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_FileHandler_open_local_file_L1480_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt14 rt17 rt18 rt20 rt22 rt25 rt29 rt30 rt34 rt36 rt37 rt40 rt42 rt44 rt46 rt49 rt51 rt53 rt55 rt57 k_1 k_2 k_5 mod1 mod3 g5 arg1 a8 callkw10 g12 a15 call16 a19 a21 m23 .null a26 callkw28 m31 .null call33 res35 a38 res41 call43 g45 callkw48 g50 g52 call54 call56 kw9 kw27 kw47
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) hp_37 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_39) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_40) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44 hp_45 (concrete_loadGlobal_of_read _ _ _ _ hlg_46) hp_47 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_51 hp_52 (concrete_loadGlobal_of_read _ _ _ _ hlg_53) (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_58 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_62

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (arg6 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_HTTPPasswordMgr_add_password_L810_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg6)) } = rt2) →
    (6 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt4) f "isinstance" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt1 rt2 rt4 k_1 k_2 arg0 arg6 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlge_6
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_HTTPPasswordMgr_add_password_L810_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 k_1 k_2 arg0 arg6 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_6)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_HTTPPasswordMgr_is_suburi_L866_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_HTTPPasswordMgr_is_suburi_L866_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_HTTPPasswordMgr_reduce_uri_L832_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "urlsplit" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_HTTPPasswordMgr_reduce_uri_L832_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ProxyHandler_proxy_open_L777_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 k_6 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ProxyHandler_proxy_open_L777_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py__parse_proxy_L729_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_splittype" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py__parse_proxy_L729_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_8 : Val) (k_9 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py__proxy_bypass_macosx_sysconf_L1960_code k_1 k_2 k_3 k_8 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "fnmatch" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt2 k_1 k_2 k_3 k_8 k_9 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py__proxy_bypass_macosx_sysconf_L1960_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_2 k_3 k_8 k_9 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val) (a3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ftpwrapper_close_L1869_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "keepalive" (.bool false)) →
    (ConcreteAttrRead2 (rt1) (arg0) "refcount" (a3)) →
    (ConcreteCompare 58 (a3) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt1 arg0 a3 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hga_2 hcm_3
  let rt2 := rt1
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ftpwrapper_close_L1869_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 arg0 a3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (res8 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ftpwrapper_file_close_L1874_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "endtransfer" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "refcount" (a7)) →
    (ConcreteBinOp2 (rt5) 23 (a7) (Val.int 1) (res8)) →
    (ConcreteAttrWrite (rt5) (rt10) (arg0) "refcount" (res8)) →
    (ConcreteAttrRead2 (rt10) (arg0) "refcount" (a12)) →
    (ConcreteCompare 58 (a12) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt5 rt10 arg0 m2 call4 a7 res8 a12 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hbo_7 hsa_8 hga_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ftpwrapper_file_close_L1874_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt11 rt13 arg0 m2 .null call4 a7 res8 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt16 : Rt) (rt21 : Rt) (rt28 : Rt) (rt32 : Rt) (rt37 : Rt) (rt42 : Rt) (k_4 : Val) (k_11 : Val) (mod1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (arg2 : Val) (a11 : Val) (m13 : Val) (call15 : Val) (arg1 : Val) (g22 : Val) (m25 : Val) (call27 : Val) (a30 : Val) (call31 : Val) (a34 : Val) (res35 : Val) (m39 : Val) (call41 : Val) (arg7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ftpwrapper_retrfile_L1816_code k_4 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[7]? = some arg7) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "ftplib" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt2) (arg0) "endtransfer" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteContains (rt7) (k_11) (arg2) true) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "ftp" (a11)) →
    (ConcreteMethodRead (rt7) (a11) "voidcmd" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.str "TYPE A"])) ([]) (rt7) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt16) (arg1) false) →
    (ConcreteTruthy (rt16) (.none) true) →
    (ConcreteAttrWrite (rt16) (rt21) (arg0) "busy" (Val.int 1)) →
    (ConcreteGlobalRead (rt21) f "addclosehook" (g22)) →
    (ConcreteMethodRead (rt21) (.none) "makefile" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [.str "rb"])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrRead2 (rt28) (arg0) "file_close" (a30)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [call27, a30])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteAttrRead2 (rt32) (arg0) "refcount" (a34)) →
    (ConcreteBinOp2 (rt32) 13 (a34) (Val.int 1) (res35)) →
    (ConcreteAttrWrite (rt32) (rt37) (arg0) "refcount" (res35)) →
    (ConcreteMethodRead (rt37) (.none) "close" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [])) ([]) (rt37) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (((arg7 : Val) == Val.null) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 61) f none rt = .ok (.ref (rt42).heap.size) { { rt42 with heap := (rt42).heap.push (.tuple ([call31, arg7] : List Val).toArray) } with pyRecursionRemaining := ({ rt42 with heap := (rt42).heap.push (.tuple ([call31, arg7] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt2 rt7 rt16 rt21 rt28 rt32 rt37 rt42 k_4 k_11 mod1 arg0 m4 call6 arg2 a11 m13 call15 arg1 g22 m25 call27 a30 call31 a34 res35 m39 call41 arg7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 him_4 hp_5 hgm_6 hcall_0 hp_10 hct_11 hp_12 hp_13 hga_14 hgm_15 hcall_1 hp_19 hp_20 htr_21 htr_22 hsa_23 hlg_24 hgm_25 hcall_2 hp_29 hga_30 hcall_3 hp_34 hp_35 hga_36 hbo_37 hsa_38 hgm_39 hcall_4 hp_43 hp_44
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := rt16
  let rt20 := rt18
  let rt23 := rt21
  let rt24 := rt23
  let rt29 := rt28
  let rt33 := rt32
  let rt36 := rt33
  let rt38 := rt37
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_ftpwrapper_retrfile_L1816_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt12 rt16 rt18 rt20 rt21 rt23 rt24 rt28 rt29 rt32 rt33 rt36 rt37 rt38 rt42 k_4 k_11 mod1 arg0 m4 .null call6 arg2 a11 m13 .null call15 arg1 g22 m25 .null call27 a30 call31 a34 res35 m39 .null call41 arg7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 hp_35 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43 hp_44

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (k_7 : Val) (k_10 : Val) (k_14 : Val) (k_15 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_pathname2url_L1712_code k_5 k_7 k_10 k_14 k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_5 k_7 k_10 k_14 k_15 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_pathname2url_L1712_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 k_7 k_10 k_14 k_15 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_6 : Val) (k_10 : Val) (k_11 : Val) (k_13 : Val) (k_15 : Val) (k_18 : Val) (k_19 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_url2pathname_L1673_code k_2 k_6 k_10 k_11 k_13 k_15 k_18 k_19)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 k_2 k_6 k_10 k_11 k_13 k_15 k_18 k_19 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_request_py_url2pathname_L1673_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_6 k_10 k_11 k_13 k_15 k_18 k_19 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_response_py_addbase___init___L19_code k_1)) →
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
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_response_py_addbase___init___L19_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_RobotFileParser_parse_L93_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "Entry" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_RobotFileParser_parse_L93_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt9 : Rt) (rt11 : Rt) (rt16 : Rt) (rt21 : Rt) (k_6 : Val) (ev1 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (a13 : Val) (arg0 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_RobotFileParser_read_L62_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "urllib" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "urllib" (g3)) →
    (ConcreteAttrRead2 (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) (g3) "error" (a6)) →
    (ConcreteAttrRead2 (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) (a6) "HTTPError" (a8)) →
    (checkExceptTypeValid (a8) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt9) →
    (givenMatches (ev1) 8 (a8) (rt9) = .ok true rt11) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (ev1) "code" (a13)) →
    (ConcreteContains (rt11) (k_6) (a13) true) →
    (ConcreteAttrWrite (rt11) (rt16) (arg0) "disallow_all" (.bool true)) →
    (ConcreteMethodRead (rt16) (ev1) "close" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (((.none : Val) == Val.null) = false) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt21) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt21)).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt2 rt9 rt11 rt16 rt21 k_6 ev1 g3 a6 a8 a13 arg0 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hlge_1 hlg_2 hga_3 hga_4 hp_5 hp_6 hp_7 hga_8 hct_9 hsa_10 hgm_11 hcall_0 hp_15 hp_16 hp_17 hp_18
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  let rt15 := rt12
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_RobotFileParser_read_L62_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt12 rt15 rt16 rt17 rt21 k_6 ev1 g3 a6 a8 a13 arg0 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 hp_17 hp_18

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt18 : Rt) (rt23 : Rt) (rt24 : Rt) (rt29 : Rt) (rt32 : Rt) (rt35 : Rt) (rt36 : Rt) (arg1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g15 : Val) (call17 : Val) (m20 : Val) (call22 : Val) (arg0 : Val) (m26 : Val) (call28 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_RuleLine___init___L232_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (.str "") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "re" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "sub" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [.str "[*]{2,}", .str "*", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "re" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "sub" (a12)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [.str "[$][$*]+", .str "$", call7])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "normalize_pattern" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call13])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt18) (call17) "endswith" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.str "$"])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "fullmatch" (call22)) →
    (ConcreteMethodRead (rt24) (call17) "rstrip" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.str "$"])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteContains (rt29) (call28) (.str "$") false) →
    (ConcreteAttrWrite (rt29) (rt32) (arg0) "matcher" (.none)) →
    (ConcreteContains (rt32) (call28) (.str "*") false) →
    (ConcreteAttrWrite (rt32) (rt35) (arg0) "path" (call28)) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "allowance" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 54) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt8 rt14 rt18 rt23 rt24 rt29 rt32 rt35 rt36 arg1 g3 a6 call7 g9 a12 call13 g15 call17 m20 call22 arg0 m26 call28 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hlg_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hcall_1 hp_16 hp_17 hlg_18 hcall_2 hp_22 hp_23 hgm_24 hcall_3 hp_28 hsa_29 hgm_30 hcall_4 hp_34 hp_35 hct_36 hsa_37 hct_38 hsa_39 hsa_40
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt14
  let rt19 := rt18
  let rt25 := rt24
  let rt31 := rt29
  let rt34 := rt32
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_RuleLine___init___L232_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt19 rt23 rt24 rt25 rt29 rt31 rt32 rt34 rt35 rt36 arg1 g3 a6 call7 g9 a12 call13 g15 call17 m20 .null call22 arg0 m26 .null call28 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 hp_35 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_normalize_pattern_L342_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "partition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 k_2 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_normalize_pattern_L342_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_normalize_uri_L334_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "partition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_urllib_robotparser_py_normalize_uri_L334_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID___getstate___L276_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "int" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID___getstate___L276_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt20 : Rt) (rt27 : Rt) (k_8 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (m2 : Val) (call4 : Val) (g10 : Val) (arg6 : Val) (g14 : Val) (m17 : Val) (arg0 : Val) (call19 : Val) (g21 : Val) (m24 : Val) (arg7 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID___init___L178_code k_8)) →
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
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1, arg2, arg3, arg4, arg5] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "count" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.none])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1, arg2, arg3, arg4, arg5] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteCompare 119 (call4) (Val.int 4) (.bool false)) →
    ((arg5 : Val) ≠ Val.none) →
    (ConcreteCompare 58 (Val.int 0) (arg5) (.bool true)) →
    (ConcreteGlobalRead (rt5) f "_UINT_128_MAX" (g10)) →
    (ConcreteCompare 58 (arg5) (g10) (.bool true)) →
    ((arg6 : Val) = Val.none) →
    (ConcreteGlobalRead (rt5) f "object" (g14)) →
    (ConcreteMethodRead (rt5) (g14) "__setattr__" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg0, .str "int", arg5])) ([]) (rt5) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "object" (g21)) →
    (ConcreteMethodRead (rt20) (g21) "__setattr__" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [arg0, .str "is_safe", arg7])) ([]) (rt20) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt5 rt20 rt27 k_8 arg1 arg2 arg3 arg4 arg5 m2 call4 g10 arg6 g14 m17 arg0 call19 g21 m24 arg7 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hgm_8 hcall_0 hp_12 hcm_13 hp_14 hcm_15 hlg_16 hcm_17 hp_18 hlg_19 hgm_20 hcall_1 hp_24 hlg_25 hgm_26 hcall_2 hp_30
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([arg1, arg2, arg3, arg4, arg5] : List Val).toArray) }
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := rt8
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt22 := rt20
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID___init___L178_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt11 rt12 rt15 rt16 rt20 rt22 rt23 rt27 k_8 arg1 arg2 arg3 arg4 arg5 m2 .null call4 g10 arg6 g14 m17 .null arg0 call19 g21 m24 .null arg7 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt20 : Rt) (rt31 : Rt) (arg1 : Val) (g3 : Val) (g7 : Val) (m10 : Val) (arg0 : Val) (call12 : Val) (g14 : Val) (m17 : Val) (call19 : Val) (g21 : Val) (m24 : Val) (g26 : Val) (a29 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID__from_int_L268_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (Val.int 0) (arg1) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_UINT_128_MAX" (g3)) →
    (ConcreteCompare 58 (arg1) (g3) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "__new__" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "object" (g14)) →
    (ConcreteMethodRead (rt13) (g14) "__setattr__" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [call12, .str "int", arg1])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "object" (g21)) →
    (ConcreteMethodRead (rt20) (g21) "__setattr__" (m24)) →
    (ConcreteGlobalRead (rt20) f "SafeUUID" (g26)) →
    (ConcreteAttrRead2 (rt20) (g26) "unknown" (a29)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [call12, .str "is_safe", a29])) ([]) (rt20) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (call12) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt13 rt20 rt31 arg1 g3 g7 m10 arg0 call12 g14 m17 call19 g21 m24 g26 a29 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hcm_4 hlg_5 hgm_6 hcall_0 hp_10 hp_11 hlg_12 hgm_13 hcall_1 hp_17 hlg_18 hgm_19 hlg_20 hga_21 hcall_2 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt15 := rt13
  let rt16 := rt15
  let rt22 := rt20
  let rt23 := rt22
  let rt27 := rt23
  let rt28 := rt27
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID__from_int_L268_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt13 rt15 rt16 rt20 rt22 rt23 rt27 rt28 rt31 arg1 g3 g7 m10 .null arg0 call12 g14 m17 .null call19 g21 m24 .null g26 a29 call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (res11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID_time_L371_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "version" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 6) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "version" (a6)) →
    (ConcreteCompare 88 (a6) (Val.int 7) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "int" (a10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 9 (a10) (Val.int 80) (res11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (res11) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt arg0 a2 a6 a10 res11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hcm_4 hga_5 hbo_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID_time_L371_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 rt9 rt12 arg0 a2 a6 a10 res11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID_version_L418_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "variant" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "RFC_4122" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P f rt arg0 a2 g3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_UUID_version_L418_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt17 : Rt) (rt24 : Rt) (rt29 : Rt) (rt39 : Rt) (rt42 : Rt) (k_4 : Val) (k_7 : Val) (k_8 : Val) (mod1 : Val) (mod3 : Val) (mod5 : Val) (mod7 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (call16 : Val) (m19 : Val) (a22 : Val) (call23 : Val) (m26 : Val) (call28 : Val) (m31 : Val) (arg0 : Val) (a34 : Val) (m36 : Val) (call38 : Val) (callkw41 : Val) (kw40 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py__get_command_stdout_L424_code k_4 k_7 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "io" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "os" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (3 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "shutil" (.none) (Val.int 0) (rt4) (rt6) (mod5)) →
    (4 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "subprocess" (.none) (Val.int 0) (rt6) (rt8) (mod7)) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt8) (mod3) "environ" (a10)) →
    (ConcreteMethodRead (rt8) (a10) "get" (m12)) →
    (ConcreteAttrRead2 (rt8) (mod3) "defpath" (a15)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "PATH", a15])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (call16) "split" (m19)) →
    (ConcreteAttrRead2 (rt17) (mod3) "pathsep" (a22)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [a22])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt24) (call23) "extend" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.ref (rt24).heap.size])) ([]) ({ rt24 with heap := (rt24).heap.push (.list ([.str "/sbin", .str "/usr/sbin"] : List Val).toArray) }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (mod5) "which" (m31)) →
    (ConcreteAttrRead2 (rt29) (mod3) "pathsep" (a34)) →
    (ConcreteMethodRead (rt29) (a34) "join" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [call23])) ([]) (rt29) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (kwNames (k_4) (rt39) = .ok kw40 (rt39)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [arg0, call38])) (kw40) (rt39) (rt42) (callkw41)) →
    (rt42.pendingExc = .null) →
    (7 < f.fast.size) →
    ((callkw41 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt2 rt4 rt6 rt8 rt17 rt24 rt29 rt39 rt42 k_4 k_7 k_8 mod1 mod3 mod5 mod7 a10 m12 a15 call16 m19 a22 call23 m26 call28 m31 arg0 a34 m36 call38 callkw41 kw40 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 him_3 hp_4 him_5 hp_6 him_7 hp_8 hga_9 hgm_10 hga_11 hcall_0 hp_15 hgm_16 hga_17 hcall_1 hp_21 hp_22 hgm_23 hcall_2 hp_27 hgm_28 hga_29 hgm_30 hcall_3 hp_34 hp_35 hcall_4 hp_39 hp_40 hp_41
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt18 := rt17
  let rt21 := rt18
  let rt25 := rt24
  let rt30 := rt29
  let rt33 := rt30
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py__get_command_stdout_L424_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt14 rt17 rt18 rt21 rt24 rt25 rt29 rt30 rt33 rt35 rt39 rt42 k_4 k_7 k_8 mod1 mod3 mod5 mod7 a10 m12 .null a15 call16 m19 .null a22 call23 m26 .null call28 m31 .null arg0 a34 m36 .null call38 callkw41 kw40
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_5 fr)) hp_6 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_7 fr)) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 hp_35 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 hp_40 hp_41

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val) (g8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py__parse_mac_L509_code k_1 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "split" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_MAC_DELIM" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "len" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [call6])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteCompare 119 (call10) (Val.int 6) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt7 rt11 k_1 k_3 k_4 arg0 m2 g4 call6 g8 call10 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py__parse_mac_L509_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt12 k_1 k_3 k_4 arg0 m2 .null g4 call6 g8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_6 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_uuid1_L726_code k_1 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_generate_time_safe" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 k_1 k_6 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bq.w22bq_Lib_uuid_py_uuid1_L726_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_6 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (g1 : Val) (m4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (call12 : Val) (res14 : Val) (res16 : Val) (res18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py__uuid7_get_counter_and_tail_L836_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "from_bytes" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g6) "urandom" (a9)) →
    (ConcreteExtCall2 ext (a9) ((withSelf (.null) [Val.int 10])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 9 (call12) (Val.int 32) (res14)) →
    (ConcreteBinOp2 (rt13) 1 (res14) (.int (2199023255551)) (res16)) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 1 (call12) (.int (4294967295)) (res18)) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.ref (rt13).heap.size) { { rt13 with heap := (rt13).heap.push (.tuple ([res16, res18] : List Val).toArray) } with pyRecursionRemaining := ({ rt13 with heap := (rt13).heap.push (.tuple ([res16, res18] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt11 rt13 g1 m4 g6 a9 call10 call12 res14 res16 res18 h0 hc hip hst hown hrec hexc hlg_0 hgm_1 hlg_2 hga_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 hbo_13 hbo_14 hp_15 hbo_16 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt3
  let rt8 := rt7
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py__uuid7_get_counter_and_tail_L836_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt11 rt13 rt15 rt17 rt19 g1 m4 .null g6 a9 call10 call12 res14 res16 res18
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_13 : Val) (k_17 : Val) (k_24 : Val) (k_28 : Val) (k_33 : Val) (k_37 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_main_L935_code k_13 k_17 k_24 k_28 k_33 k_37)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "uuid1" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 k_13 k_17 k_24 k_28 k_33 k_37 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_main_L935_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_13 k_17 k_24 k_28 k_33 k_37 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt20 : Rt) (rt30 : Rt) (rt32 : Rt) (rt47 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (mod9 : Val) (m12 : Val) (arg0 : Val) (a15 : Val) (res16 : Val) (callkw19 : Val) (g21 : Val) (m24 : Val) (m27 : Val) (call29 : Val) (call31 : Val) (g33 : Val) (res35 : Val) (g37 : Val) (res39 : Val) (g41 : Val) (m44 : Val) (call46 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid3_L764_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "hashlib" (.none) (Val.int 0) (rt6) (rt10) (mod9)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt10) (mod9) "md5" (m12)) →
    (ConcreteAttrRead2 (rt10) (arg0) "bytes" (a15)) →
    (ConcreteBinOp2 (rt10) 0 (a15) (arg1) (res16)) →
    (kwNames (k_2) (rt10) = .ok kw18 (rt10)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [res16, .bool false])) (kw18) (rt10) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "int" (g21)) →
    (ConcreteMethodRead (rt20) (g21) "from_bytes" (m24)) →
    (ConcreteMethodRead (rt20) (callkw19) "digest" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt20) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [call29])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt32) f "_RFC_4122_CLEARFLAGS_MASK" (g33)) →
    (ConcreteBinOp2 (rt32) 14 (call31) (g33) (res35)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt32) f "_RFC_4122_VERSION_3_FLAGS" (g37)) →
    (ConcreteBinOp2 (rt32) 20 (res35) (g37) (res39)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt32) f "UUID" (g41)) →
    (ConcreteMethodRead (rt32) (g41) "_from_int" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [res39])) ([]) (rt32) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (call46) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt6 rt10 rt20 rt30 rt32 rt47 k_2 g1 arg1 g3 call5 mod9 m12 arg0 a15 res16 callkw19 g21 m24 m27 call29 call31 g33 res35 g37 res39 g41 m44 call46 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 him_9 hp_10 hgm_11 hga_12 hbo_13 hp_14 hcall_1 hp_18 hp_19 hlg_20 hgm_21 hgm_22 hcall_2 hp_26 hcall_3 hp_30 hp_31 hlg_32 hbo_33 hp_34 hlg_35 hbo_36 hp_37 hlg_38 hgm_39 hcall_4 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt14 := rt11
  let rt17 := rt14
  let rt22 := rt20
  let rt23 := rt22
  let rt26 := rt23
  let rt34 := rt32
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt43 := rt42
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid3_L764_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt17 rt20 rt22 rt23 rt26 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt43 rt47 k_2 g1 arg1 g3 call5 mod9 m12 .null arg0 a15 res16 callkw19 g21 m24 .null m27 .null call29 call31 g33 res35 g37 res39 g41 m44 .null call46 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_9 fr)) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt20 : Rt) (rt30 : Rt) (rt34 : Rt) (rt49 : Rt) (k_2 : Val) (k_3 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (mod9 : Val) (m12 : Val) (arg0 : Val) (a15 : Val) (res16 : Val) (callkw19 : Val) (g21 : Val) (m24 : Val) (m27 : Val) (call29 : Val) (res31 : Val) (call33 : Val) (g35 : Val) (res37 : Val) (g39 : Val) (res41 : Val) (g43 : Val) (m46 : Val) (call48 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid5_L782_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "hashlib" (.none) (Val.int 0) (rt6) (rt10) (mod9)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt10) (mod9) "sha1" (m12)) →
    (ConcreteAttrRead2 (rt10) (arg0) "bytes" (a15)) →
    (ConcreteBinOp2 (rt10) 0 (a15) (arg1) (res16)) →
    (kwNames (k_2) (rt10) = .ok kw18 (rt10)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [res16, .bool false])) (kw18) (rt10) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "int" (g21)) →
    (ConcreteMethodRead (rt20) (g21) "from_bytes" (m24)) →
    (ConcreteMethodRead (rt20) (callkw19) "digest" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt20) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteBinOp2 (rt30) 26 (call29) (k_3) (res31)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [res31])) ([]) (rt30) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt34) f "_RFC_4122_CLEARFLAGS_MASK" (g35)) →
    (ConcreteBinOp2 (rt34) 14 (call33) (g35) (res37)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt34) f "_RFC_4122_VERSION_5_FLAGS" (g39)) →
    (ConcreteBinOp2 (rt34) 20 (res37) (g39) (res41)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt34) f "UUID" (g43)) →
    (ConcreteMethodRead (rt34) (g43) "_from_int" (m46)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [res41])) ([]) (rt34) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (call48) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 rt10 rt20 rt30 rt34 rt49 k_2 k_3 g1 arg1 g3 call5 mod9 m12 arg0 a15 res16 callkw19 g21 m24 m27 call29 res31 call33 g35 res37 g39 res41 g43 m46 call48 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 him_9 hp_10 hgm_11 hga_12 hbo_13 hp_14 hcall_1 hp_18 hp_19 hlg_20 hgm_21 hgm_22 hcall_2 hp_26 hbo_27 hcall_3 hp_31 hp_32 hlg_33 hbo_34 hp_35 hlg_36 hbo_37 hp_38 hlg_39 hgm_40 hcall_4 hp_44
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt14 := rt11
  let rt17 := rt14
  let rt22 := rt20
  let rt23 := rt22
  let rt26 := rt23
  let rt32 := rt30
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  let rt45 := rt44
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid5_L782_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt17 rt20 rt22 rt23 rt26 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt45 rt49 k_2 k_3 g1 arg1 g3 call5 mod9 m12 .null arg0 a15 res16 callkw19 g21 m24 .null m27 .null call29 res31 call33 g35 res37 g39 res41 g43 m46 .null call48 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_9 fr)) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt13 : Rt) (rt46 : Rt) (mod1 : Val) (a4 : Val) (call5 : Val) (res7 : Val) (res9 : Val) (g11 : Val) (arg1 : Val) (res14 : Val) (res16 : Val) (res18 : Val) (res20 : Val) (arg0 : Val) (res22 : Val) (res24 : Val) (res26 : Val) (res28 : Val) (res30 : Val) (res32 : Val) (res34 : Val) (g36 : Val) (res38 : Val) (g40 : Val) (m43 : Val) (call45 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid6_L796_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "time" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt2) (mod1) "time_ns" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt6) 2 (call5) (Val.int 100) (res7)) →
    (ConcreteBinOp2 (rt6) 0 (res7) (.int (122192928000000000)) (res9)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_last_timestamp_v6" (g11)) →
    ((g11 : Val) = Val.none) →
    ((dictSetStr f.globals "_last_timestamp_v6" (res9) : RM Unit) (rt6) = .ok () rt13) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteBinOp2 (rt13) 9 (res9) (Val.int 12) (res14)) →
    (ConcreteBinOp2 (rt13) 1 (res14) (.int (281474976710655)) (res16)) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 1 (res9) (.int (4095)) (res18)) →
    (7 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 1 (arg1) (.int (16383)) (res20)) →
    (8 < f.fast.size) →
    ((arg0 : Val) ≠ Val.none) →
    (ConcreteBinOp2 (rt13) 3 (res16) (Val.int 80) (res22)) →
    (9 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 3 (res18) (Val.int 64) (res24)) →
    (ConcreteBinOp2 (rt13) 20 (res22) (res24) (res26)) →
    (9 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 3 (res20) (Val.int 48) (res28)) →
    (ConcreteBinOp2 (rt13) 20 (res26) (res28) (res30)) →
    (9 < f.fast.size) →
    (ConcreteBinOp2 (rt13) 1 (arg0) (.int (281474976710655)) (res32)) →
    (ConcreteBinOp2 (rt13) 20 (res30) (res32) (res34)) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "_RFC_4122_VERSION_6_FLAGS" (g36)) →
    (ConcreteBinOp2 (rt13) 20 (res34) (g36) (res38)) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "UUID" (g40)) →
    (ConcreteMethodRead (rt13) (g40) "_from_int" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [res38])) ([]) (rt13) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 67) f none rt = .ok (call45) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt2 rt6 rt13 rt46 mod1 a4 call5 res7 res9 g11 arg1 res14 res16 res18 res20 arg0 res22 res24 res26 res28 res30 res32 res34 g36 res38 g40 m43 call45 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hga_4 hcall_0 hp_8 hp_9 hbo_10 hbo_11 hp_12 hlg_13 hp_14 hp_15 hp_16 hbo_17 hbo_18 hp_19 hbo_20 hp_21 hbo_22 hp_23 hp_24 hbo_25 hp_26 hbo_27 hbo_28 hp_29 hbo_30 hbo_31 hp_32 hbo_33 hbo_34 hp_35 hlg_36 hbo_37 hp_38 hlg_39 hgm_40 hcall_1 hp_44
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  let rt29 := rt27
  let rt31 := rt29
  let rt33 := rt31
  let rt35 := rt33
  let rt37 := rt35
  let rt39 := rt37
  let rt41 := rt39
  let rt42 := rt41
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid6_L796_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt42 rt46 mod1 a4 call5 res7 res9 g11 arg1 res14 res16 res18 res20 arg0 res22 res24 res26 res28 res30 res32 res34 g36 res38 g40 m43 .null call45
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) hp_29 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) hp_32 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_44

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid7_L845_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid7_L845_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt25 : Rt) (arg0 : Val) (arg1 : Val) (arg2 : Val) (res1 : Val) (res3 : Val) (res5 : Val) (res7 : Val) (res9 : Val) (res11 : Val) (res13 : Val) (g15 : Val) (res17 : Val) (g19 : Val) (m22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid8_L909_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg0 : Val) ≠ Val.none) →
    ((arg1 : Val) ≠ Val.none) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg0) (.int (281474976710655)) (res1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 3 (res1) (Val.int 80) (res3)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg1) (.int (4095)) (res5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 3 (res5) (Val.int 64) (res7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 20 (res3) (res7) (res9)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg2) (.int (4611686018427387903)) (res11)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 20 (res9) (res11) (res13)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_RFC_4122_VERSION_8_FLAGS" (g15)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 20 (res13) (g15) (res17)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UUID" (g19)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g19) "_from_int" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [res17])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt25 arg0 arg1 arg2 res1 res3 res5 res7 res9 res11 res13 g15 res17 g19 m22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hbo_6 hbo_7 hp_8 hbo_9 hbo_10 hbo_11 hp_12 hbo_13 hbo_14 hp_15 hlg_16 hbo_17 hp_18 hlg_19 hgm_20 hcall_0 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_uuid_py_uuid8_L909_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt25 arg0 arg1 arg2 res1 res3 res5 res7 res9 res11 res13 g15 res17 g19 m22 .null call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_24

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt8 : Rt) (rt15 : Rt) (rt24 : Rt) (rt27 : Rt) (rt28 : Rt) (rt29 : Rt) (rt36 : Rt) (rt41 : Rt) (rt50 : Rt) (rt57 : Rt) (rt58 : Rt) (k_1 : Val) (arg0 : Val) (g3 : Val) (arg1 : Val) (callkw6 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (g30 : Val) (a33 : Val) (callkw35 : Val) (m38 : Val) (call40 : Val) (a47 : Val) (a52 : Val) (a54 : Val) (res55 : Val) (a60 : Val) (a64 : Val) (kw5 : List String) (kw34 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_read_initfp_L263_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_convert" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_soundpos" (Val.int 0)) →
    (ConcreteGlobalRead (rt2) f "_Chunk" (g3)) →
    (kwNames (k_1) (rt2) = .ok kw5 (rt2)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1, Val.int 0])) (kw5) (rt2) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_file" (callkw6)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_file" (a10)) →
    (ConcreteMethodRead (rt8) (a10) "getname" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteCompare 119 (call14) (.bytes [82, 73, 70, 70]) (.bool false)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_file" (a19)) →
    (ConcreteMethodRead (rt15) (a19) "read" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [Val.int 4])) ([]) (rt15) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteCompare 119 (call23) (.bytes [87, 65, 86, 69]) (.bool false)) →
    (ConcreteAttrWrite (rt24) (rt27) (arg0) "_fmt_chunk_read" (Val.int 0)) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "_data_chunk" (.none)) →
    (ConcreteAttrWrite (rt28) (rt29) (arg0) "_data_seek_needed" (Val.int 1)) →
    (ConcreteGlobalRead (rt29) f "_Chunk" (g30)) →
    (ConcreteAttrRead2 (rt29) (arg0) "_file" (a33)) →
    (kwNames (k_1) (rt29) = .ok kw34 (rt29)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [a33, Val.int 0])) (kw34) (rt29) (rt36) (callkw35)) →
    (rt36.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt36) (callkw35) "getname" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [])) ([]) (rt36) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (call40) (.bytes [102, 109, 116, 32]) (.bool false)) →
    (ConcreteCompare 88 (call40) (.bytes [100, 97, 116, 97]) (.bool true)) →
    (ConcreteAttrRead2 (rt41) (arg0) "_fmt_chunk_read" (a47)) →
    (ConcreteTruthy (rt41) (a47) true) →
    (ConcreteAttrWrite (rt41) (rt50) (arg0) "_data_chunk" (callkw35)) →
    (ConcreteAttrRead2 (rt50) (callkw35) "chunksize" (a52)) →
    (ConcreteAttrRead2 (rt50) (arg0) "_framesize" (a54)) →
    (ConcreteBinOp2 (rt50) 2 (a52) (a54) (res55)) →
    (ConcreteAttrWrite (rt50) (rt57) (arg0) "_nframes" (res55)) →
    (ConcreteAttrWrite (rt57) (rt58) (arg0) "_data_seek_needed" (Val.int 0)) →
    (ConcreteAttrRead2 (rt58) (arg0) "_fmt_chunk_read" (a60)) →
    (ConcreteTruthy (rt58) (a60) true) →
    (ConcreteAttrRead2 (rt58) (arg0) "_data_chunk" (a64)) →
    (ConcreteTruthy (rt58) (a64) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 87) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt1 rt2 rt7 rt8 rt15 rt24 rt27 rt28 rt29 rt36 rt41 rt50 rt57 rt58 k_1 arg0 g3 arg1 callkw6 a10 m12 call14 a19 m21 call23 g30 a33 callkw35 m38 call40 a47 a52 a54 res55 a60 a64 kw5 kw34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hlg_4 hp_5 hcall_0 hp_9 hsa_10 hga_11 hgm_12 hcall_1 hp_16 hcm_17 hga_18 hgm_19 hcall_2 hp_23 hcm_24 hsa_25 hsa_26 hsa_27 hlg_28 hga_29 hp_30 hcall_3 hp_34 hp_35 hgm_36 hcall_4 hp_40 hp_41 hcm_42 hcm_43 hga_44 htr_45 hsa_46 hga_47 hga_48 hbo_49 hsa_50 hsa_51 hga_52 htr_53 hga_54 htr_55
  let rt4 := rt2
  let rt9 := rt8
  let rt11 := rt9
  let rt16 := rt15
  let rt18 := rt16
  let rt20 := rt18
  let rt25 := rt24
  let rt31 := rt29
  let rt32 := rt31
  let rt37 := rt36
  let rt42 := rt41
  let rt44 := rt42
  let rt46 := rt44
  let rt49 := rt46
  let rt51 := rt50
  let rt53 := rt51
  let rt56 := rt53
  let rt59 := rt58
  let rt62 := rt59
  let rt63 := rt62
  let rt66 := rt63
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_read_initfp_L263_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt7 rt8 rt9 rt11 rt15 rt16 rt18 rt20 rt24 rt25 rt27 rt28 rt29 rt31 rt32 rt36 rt37 rt41 rt42 rt44 rt46 rt49 rt50 rt51 rt53 rt56 rt57 rt58 rt59 rt62 rt63 rt66 k_1 arg0 g3 arg1 callkw6 a10 m12 .null call14 a19 m21 .null call23 g30 a33 callkw35 m38 .null call40 a47 a52 a54 res55 a60 a64 kw5 kw34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) hp_30 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 hp_35 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40 hp_41 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_42) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_50) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_51) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_53) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_54) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_55)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_read_readframes_L368_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_data_seek_needed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteCompare 88 (arg1) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.bytes []) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_read_readframes_L368_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_read_setpos_L362_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_nframes" (a4)) →
    (ConcreteCompare 148 (arg1) (a4) (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_soundpos" (arg1)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_data_seek_needed" (Val.int 1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt7 rt8 arg1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hga_3 hcm_4 hsa_5 hsa_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_read_setpos_L362_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 rt8 arg1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write__patchheader_L675_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_headerwritten" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datawritten" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datalength" (a8)) →
    (ConcreteCompare 88 (a6) (a8) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P f rt arg0 a2 a6 a8 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hga_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write__patchheader_L675_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt9 arg0 a2 a6 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt26 : Rt) (rt33 : Rt) (rt34 : Rt) (rt39 : Rt) (rt90 : Rt) (rt92 : Rt) (rt101 : Rt) (rt116 : Rt) (rt118 : Rt) (rt119 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a13 : Val) (a17 : Val) (a19 : Val) (res20 : Val) (a23 : Val) (res24 : Val) (a28 : Val) (m30 : Val) (call32 : Val) (m36 : Val) (call38 : Val) (res42 : Val) (a45 : Val) (m47 : Val) (g49 : Val) (a52 : Val) (a54 : Val) (res55 : Val) (a58 : Val) (res59 : Val) (res61 : Val) (a64 : Val) (a66 : Val) (a68 : Val) (a70 : Val) (a72 : Val) (res73 : Val) (a76 : Val) (res77 : Val) (a80 : Val) (a82 : Val) (res83 : Val) (a86 : Val) (res87 : Val) (call89 : Val) (call91 : Val) (a96 : Val) (m98 : Val) (call100 : Val) (a103 : Val) (a105 : Val) (m107 : Val) (g109 : Val) (a112 : Val) (a114 : Val) (call115 : Val) (call117 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write__write_header_L643_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_headerwritten" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "write" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.bytes [82, 73, 70, 70]])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "_nframes" (a13)) →
    (ConcreteTruthy (rt11) (a13) true) →
    (ConcreteAttrRead2 (rt11) (arg0) "_nframes" (a17)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_nchannels" (a19)) →
    (ConcreteBinOp2 (rt11) 5 (a17) (a19) (res20)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_sampwidth" (a23)) →
    (ConcreteBinOp2 (rt11) 5 (res20) (a23) (res24)) →
    (ConcreteAttrWrite (rt11) (rt26) (arg0) "_datalength" (res24)) →
    (ConcreteAttrRead2 (rt26) (arg0) "_file" (a28)) →
    (ConcreteMethodRead (rt26) (a28) "tell" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "_form_length_pos" (call32)) →
    (ConcreteMethodRead (rt34) (arg0) "_needs_fact_chunk" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [])) ([]) (rt34) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt39) (call38) false) →
    (ConcreteBinOp2 (rt39) 0 (Val.int 36) (Val.int 0) (res42)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt39) (arg0) "_file" (a45)) →
    (ConcreteMethodRead (rt39) (a45) "write" (m47)) →
    (ConcreteGlobalRead (rt39) f "struct" (g49)) →
    (ConcreteAttrRead2 (rt39) (g49) "pack" (a52)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_datalength" (a54)) →
    (ConcreteBinOp2 (rt39) 0 (res42) (a54) (res55)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_datalength" (a58)) →
    (ConcreteBinOp2 (rt39) 1 (a58) (Val.int 1) (res59)) →
    (ConcreteBinOp2 (rt39) 0 (res55) (res59) (res61)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_format" (a64)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_nchannels" (a66)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_framerate" (a68)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_nchannels" (a70)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_framerate" (a72)) →
    (ConcreteBinOp2 (rt39) 5 (a70) (a72) (res73)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_sampwidth" (a76)) →
    (ConcreteBinOp2 (rt39) 5 (res73) (a76) (res77)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_nchannels" (a80)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_sampwidth" (a82)) →
    (ConcreteBinOp2 (rt39) 5 (a80) (a82) (res83)) →
    (ConcreteAttrRead2 (rt39) (arg0) "_sampwidth" (a86)) →
    (ConcreteBinOp2 (rt39) 5 (a86) (Val.int 8) (res87)) →
    (ConcreteExtCall2 ext (a52) ((withSelf (.null) [.str "<L4s4sLHHLLHH", res61, .bytes [87, 65, 86, 69], .bytes [102, 109, 116, 32], Val.int 16, a64, a66, a68, res77, res83, res87])) ([]) (rt39) (rt90) (call89)) →
    (rt90.pendingExc = .null) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [call89])) ([]) (rt90) (rt92) (call91)) →
    (rt92.pendingExc = .null) →
    (ConcreteTruthy (rt92) (call38) false) →
    (ConcreteAttrRead2 (rt92) (arg0) "_file" (a96)) →
    (ConcreteMethodRead (rt92) (a96) "write" (m98)) →
    (ConcreteExtCall2 ext (m98) ((withSelf (.null) [.bytes [100, 97, 116, 97]])) ([]) (rt92) (rt101) (call100)) →
    (rt101.pendingExc = .null) →
    (ConcreteAttrRead2 (rt101) (arg0) "_form_length_pos" (a103)) →
    ((a103 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt101) (arg0) "_file" (a105)) →
    (ConcreteMethodRead (rt101) (a105) "write" (m107)) →
    (ConcreteGlobalRead (rt101) f "struct" (g109)) →
    (ConcreteAttrRead2 (rt101) (g109) "pack" (a112)) →
    (ConcreteAttrRead2 (rt101) (arg0) "_datalength" (a114)) →
    (ConcreteExtCall2 ext (a112) ((withSelf (.null) [.str "<L", a114])) ([]) (rt101) (rt116) (call115)) →
    (rt116.pendingExc = .null) →
    (ConcreteExtCall2 ext (m107) ((withSelf (.null) [call115])) ([]) (rt116) (rt118) (call117)) →
    (rt118.pendingExc = .null) →
    (ConcreteAttrWrite (rt118) (rt119) (arg0) "_headerwritten" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 117) f none rt = .ok (.none) { rt119 with pyRecursionRemaining := (rt119).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt11 rt26 rt33 rt34 rt39 rt90 rt92 rt101 rt116 rt118 rt119 arg0 a2 a6 m8 call10 a13 a17 a19 res20 a23 res24 a28 m30 call32 m36 call38 res42 a45 m47 g49 a52 a54 res55 a58 res59 res61 a64 a66 a68 a70 a72 res73 a76 res77 a80 a82 res83 a86 res87 call89 call91 a96 m98 call100 a103 a105 m107 g109 a112 a114 call115 call117 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hgm_4 hcall_0 hp_8 hga_9 htr_10 hga_11 hga_12 hbo_13 hga_14 hbo_15 hsa_16 hga_17 hgm_18 hcall_1 hp_22 hsa_23 hgm_24 hcall_2 hp_28 hp_29 htr_30 hbo_31 hp_32 hga_33 hgm_34 hlg_35 hga_36 hga_37 hbo_38 hga_39 hbo_40 hbo_41 hga_42 hga_43 hga_44 hga_45 hga_46 hbo_47 hga_48 hbo_49 hga_50 hga_51 hbo_52 hga_53 hbo_54 hcall_3 hp_58 hcall_4 hp_62 htr_63 hga_64 hgm_65 hcall_5 hp_69 hga_70 hp_71 hga_72 hgm_73 hlg_74 hga_75 hga_76 hcall_6 hp_80 hcall_7 hp_84 hsa_85
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt18
  let rt22 := rt21
  let rt25 := rt22
  let rt27 := rt26
  let rt29 := rt27
  let rt35 := rt34
  let rt41 := rt39
  let rt43 := rt41
  let rt44 := rt43
  let rt46 := rt44
  let rt50 := rt46
  let rt51 := rt50
  let rt53 := rt51
  let rt56 := rt53
  let rt57 := rt56
  let rt60 := rt57
  let rt62 := rt60
  let rt63 := rt62
  let rt65 := rt63
  let rt67 := rt65
  let rt69 := rt67
  let rt71 := rt69
  let rt74 := rt71
  let rt75 := rt74
  let rt78 := rt75
  let rt79 := rt78
  let rt81 := rt79
  let rt84 := rt81
  let rt85 := rt84
  let rt88 := rt85
  let rt94 := rt92
  let rt95 := rt94
  let rt97 := rt95
  let rt102 := rt101
  let rt104 := rt102
  let rt106 := rt104
  let rt110 := rt106
  let rt111 := rt110
  let rt113 := rt111
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write__write_header_L643_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt15 rt16 rt18 rt21 rt22 rt25 rt26 rt27 rt29 rt33 rt34 rt35 rt39 rt41 rt43 rt44 rt46 rt50 rt51 rt53 rt56 rt57 rt60 rt62 rt63 rt65 rt67 rt69 rt71 rt74 rt75 rt78 rt79 rt81 rt84 rt85 rt88 rt90 rt92 rt94 rt95 rt97 rt101 rt102 rt104 rt106 rt110 rt111 rt113 rt116 rt118 rt119 arg0 a2 a6 m8 .null call10 a13 a17 a19 res20 a23 res24 a28 m30 .null call32 m36 .null call38 res42 a45 m47 .null g49 a52 a54 res55 a58 res59 res61 a64 a66 a68 a70 a72 res73 a76 res77 a80 a82 res83 a86 res87 call89 call91 a96 m98 .null call100 a103 a105 m107 .null g109 a112 a114 call115 call117
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_40) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_54) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_58 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_62 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_63) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_64) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_65) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_69 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_70) hp_71 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_72) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_73) (concrete_loadGlobal_of_read _ _ _ _ hlg_74) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_75) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_76) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_80 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_84 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_85)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt15 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (g5 : Val) (g7 : Val) (g11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setformat_L550_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datawritten" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "WAVE_FORMAT_IEEE_FLOAT" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "WAVE_FORMAT_PCM" (g7)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g5, g7] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (arg1) true) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g5, g7] : List Val).toArray) }) f "WAVE_FORMAT_IEEE_FLOAT" (g11)) →
    (ConcreteCompare 88 (arg1) (g11) (.bool false)) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g5, g7] : List Val).toArray) }) (rt15) (arg0) "_format" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt15 k_3 arg0 a2 arg1 g5 g7 g11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hlg_4 hlg_5 hct_6 hlg_7 hcm_8 hsa_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := { rt8 with heap := (rt8).heap.push (.tuple ([g5, g7] : List Val).toArray) }
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setformat_L550_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt15 k_3 arg0 a2 arg1 g5 g7 g11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (g7 : Val) (arg1 : Val) (call9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setframerate_L521_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datawritten" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "round" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 58 (call11) (Val.int 0) (.bool false)) →
    (ConcreteAttrWrite (rt12) (rt15) (arg0) "_framerate" (call11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt10 rt12 rt15 arg0 a2 g5 g7 arg1 call9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hlg_4 hlg_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hcm_15 hsa_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setframerate_L521_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt15 arg0 a2 g5 g7 arg1 call9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setnchannels_L494_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datawritten" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteCompare 18 (arg1) (Val.int 1) (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_nchannels" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt7 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hcm_4 hsa_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setnchannels_L494_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setparams_L568_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_datawritten" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setparams_L568_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt13 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (g7 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setsampwidth_L506_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datawritten" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_format" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "WAVE_FORMAT_IEEE_FLOAT" (g7)) →
    (ConcreteCompare 88 (a6) (g7) (.bool true)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_3) (arg1) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (arg0) "_sampwidth" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt13 k_3 arg0 a2 a6 g7 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hlg_5 hcm_6 hct_7 hsa_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_setsampwidth_L506_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 k_3 arg0 a2 a6 g7 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a7 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_writeframes_L605_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "writeframesraw" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_datalength" (a7)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_datawritten" (a9)) →
    (ConcreteCompare 119 (a7) (a9) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 a7 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hga_8 hcm_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22br.w22br_Lib_wave_py_Wave_write_writeframes_L605_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 arg0 m2 .null arg1 call4 a7 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard177_bridge_count : Nat := 75
def shard177_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard177_bridge_thm : shard177_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-177"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["libBridgesExt_shard_177"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (44 ok, 31 err; 43 pure, 32 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt177.lean"
    status := .proven
    prop := ``shard177_bridge_spec
    thm := some ``shard177_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt177
