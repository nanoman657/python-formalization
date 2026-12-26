import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17at
import PyLean.Bytecode.Wave17au
import PyLean.Bytecode.Wave17av
import PyLean.Bytecode.Wave17aw
import PyLean.Bytecode.Wave17ax

/-!
PyLean.Tier2.LibBridgesExt90 — Auto-generated ConcreteBridgeExt2 Shards (Shard 90, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt90

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt7 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt14 : Rt) (rt16 : Rt) (rt23 : Rt) (rt30 : Rt) (rt37 : Rt) (rt44 : Rt) (rt51 : Rt) (rt58 : Rt) (arg1 : Val) (arg0 : Val) (g4 : Val) (call6 : Val) (a9 : Val) (mp13 : Val) (m18 : Val) (g20 : Val) (call22 : Val) (m25 : Val) (g27 : Val) (call29 : Val) (m32 : Val) (g34 : Val) (call36 : Val) (m39 : Val) (g41 : Val) (call43 : Val) (m46 : Val) (g48 : Val) (call50 : Val) (m53 : Val) (g55 : Val) (call57 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py_TestCase___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_testMethodName" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_outcome" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_testMethodDoc" (.str "No test")) →
    (ConcreteGlobalRead (rt3) f "getattr" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg0, arg1])) ([]) (rt3) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (call6) "__doc__" (a9)) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_testMethodDoc" (a9)) →
    (ConcreteAttrWrite ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) (rt11) (arg0) "_cleanups" (.ref (rt10).heap.size)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_subtest" (.none)) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (ConcreteAttrWrite (rt14) (rt16) (arg0) "_type_equality_funcs" (mp13)) →
    (ConcreteMethodRead (rt16) (arg0) "addTypeEqualityFunc" (m18)) →
    (ConcreteGlobalRead (rt16) f "dict" (g20)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [g20, .str "assertDictEqual"])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteMethodRead (rt23) (arg0) "addTypeEqualityFunc" (m25)) →
    (ConcreteGlobalRead (rt23) f "list" (g27)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [g27, .str "assertListEqual"])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "addTypeEqualityFunc" (m32)) →
    (ConcreteGlobalRead (rt30) f "tuple" (g34)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [g34, .str "assertTupleEqual"])) ([]) (rt30) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteMethodRead (rt37) (arg0) "addTypeEqualityFunc" (m39)) →
    (ConcreteGlobalRead (rt37) f "set" (g41)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [g41, .str "assertSetEqual"])) ([]) (rt37) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteMethodRead (rt44) (arg0) "addTypeEqualityFunc" (m46)) →
    (ConcreteGlobalRead (rt44) f "frozenset" (g48)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [g48, .str "assertSetEqual"])) ([]) (rt44) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteMethodRead (rt51) (arg0) "addTypeEqualityFunc" (m53)) →
    (ConcreteGlobalRead (rt51) f "str" (g55)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [g55, .str "assertMultiLineEqual"])) ([]) (rt51) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 66) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt1 rt2 rt3 rt7 rt10 rt11 rt12 rt14 rt16 rt23 rt30 rt37 rt44 rt51 rt58 arg1 arg0 g4 call6 a9 mp13 m18 g20 call22 m25 g27 call29 m32 g34 call36 m39 g41 call43 m46 g48 call50 m53 g55 call57 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hlg_5 hcall_0 hp_9 hp_10 hga_11 hsa_12 hsa_13 hsa_14 hp_15 hsa_17 hgm_18 hlg_19 hcall_1 hp_23 hgm_24 hlg_25 hcall_2 hp_29 hgm_30 hlg_31 hcall_3 hp_35 hgm_36 hlg_37 hcall_4 hp_41 hgm_42 hlg_43 hcall_5 hp_47 hgm_48 hlg_49 hcall_6 hp_53
  let rt5 := rt3
  let rt8 := rt7
  let rt15 := rt14
  let rt17 := rt16
  let rt21 := rt17
  let rt24 := rt23
  let rt28 := rt24
  let rt31 := rt30
  let rt35 := rt31
  let rt38 := rt37
  let rt42 := rt38
  let rt45 := rt44
  let rt49 := rt45
  let rt52 := rt51
  let rt56 := rt52
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py_TestCase___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt8 rt10 rt11 rt12 rt14 rt15 rt16 rt17 rt21 rt23 rt24 rt28 rt30 rt31 rt35 rt37 rt38 rt42 rt44 rt45 rt49 rt51 rt52 rt56 rt58 arg1 arg0 g4 call6 a9 mp13 m18 .null g20 call22 m25 .null g27 call29 m32 .null g34 call36 m39 .null g41 call43 m46 .null g48 call50 m53 .null g55 call57
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) hp_15 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_53

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py_TestCase__tail_type_check_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py_TestCase__tail_type_check_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py__AssertWarnsContext___enter___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py__AssertWarnsContext___enter___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py_expectedFailure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "__unittest_expecting_failure__" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (arg0) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_case_py_expectedFailure_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt27 : Rt) (rt29 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (arg0 : Val) (m22 : Val) (g24 : Val) (call26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "issubclass" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "suite" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "TestSuite" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "case" (g11)) →
    (ConcreteAttrRead2 (rt8) (g11) "TestCase" (a14)) →
    (ConcreteGlobalRead (rt8) f "case" (g15)) →
    (ConcreteAttrRead2 (rt8) (g15) "FunctionTestCase" (a18)) →
    (ConcreteContains ({ rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) }) (.ref (rt8).heap.size) (arg1) true) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ { rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) } with heap := ({ rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (arg0) "suiteClass" (m22)) →
    (ConcreteGlobalRead ({ { rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) } with heap := ({ rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) f "map" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg1, .ref ({ rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) }).heap.size])) ([]) ({ { rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) } with heap := ({ rt8 with heap := (rt8).heap.push (.tuple ([a14, a18] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [call26])) ([]) (rt27) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt8 rt27 rt29 g1 arg1 g3 a6 call7 g11 a14 g15 a18 arg0 m22 g24 call26 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hga_4 hcall_0 hp_8 htr_9 hlg_10 hga_11 hlg_12 hga_13 hct_14 hp_15 hgm_16 hlg_17 hcall_1 hp_21 hcall_2 hp_25 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := { rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) }
  let rt21 := { rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }
  let rt25 := rt21
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt25 rt27 rt29 g1 arg1 g3 a6 call7 g11 a14 g15 a18 arg0 m22 .null g24 call26 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_14) hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt10 : Rt) (rt16 : Rt) (rt18 : Rt) (arg0 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (arg1 : Val) (call17 : Val) (cv1 : String) (cv9 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_loader_py__make_failed_import_test_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteExtStr ext (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (.str cv1)) →
    (ConcreteGlobalRead (rt2) f "traceback" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "format_exc" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtStr ext (call7) (rt8) (rt10) (.str cv9)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_make_failed_test" (g11)) →
    (ConcreteGlobalRead (rt10) f "ImportError" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [.str (String.join (([Val.str "Failed to import test module: ", Val.str cv1, Val.str "\n", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, call15, arg1, .str (String.join (([Val.str "Failed to import test module: ", Val.str cv1, Val.str "\n", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt2 rt8 rt10 rt16 rt18 arg0 g3 a6 call7 g11 g13 call15 arg1 call17 cv1 cv9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hst_2 hlg_3 hga_4 hcall_0 hp_8 hst_9 hp_10 hlg_11 hlg_12 hcall_1 hp_16 hcall_2 hp_20
  let rt4 := rt2
  let rt5 := rt4
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_loader_py__make_failed_import_test_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt18 arg0 g3 a6 call7 g11 g13 call15 arg1 call17 cv1 cv9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (k_2 : Val) (arg0 : Val) (arg1 : Val) (m5 : Val) (arg2 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram__do_discovery_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "start" (.str ".")) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "pattern" (.str "test*.py")) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "top" (.none)) →
    (arg1 = .none) →
    (ConcreteMethodRead (rt3) (arg0) "createTests" (m5)) →
    (kwNames (k_2) (rt3) = .ok kw7 (rt3)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [.bool true, arg2])) (kw7) (rt3) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 k_2 arg0 arg1 m5 arg2 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hsa_5 hp_6 hgm_7 hp_8 hcall_0 hp_12
  let rt4 := rt3
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram__do_discovery_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt9 k_2 arg0 arg1 m5 .null arg2 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_7 : Val) (k_17 : Val) (k_18 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_code k_0 k_7 k_17 k_18)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "argparse" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 k_0 k_7 k_17 k_18 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_7 k_17 k_18 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram__print_help_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "module" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram__print_help_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (rt23 : Rt) (rt28 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a9 : Val) (m11 : Val) (arg1 : Val) (res13 : Val) (call15 : Val) (a18 : Val) (a22 : Val) (m25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram_parseArgs_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_initArgParsers" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "module" (a7)) →
    (a7 ≠ .none) →
    (ConcreteAttrRead2 (rt5) (arg0) "_main_parser" (a9)) →
    (ConcreteMethodRead (rt5) (a9) "parse_args" (m11)) →
    (ConcreteBinOp2 (rt5) 26 (arg1) (k_3) (res13)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [res13, arg0])) ([]) (rt5) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrRead2 (rt16) (arg0) "tests" (a18)) →
    (ConcreteTruthy (rt16) (a18) false) →
    (ConcreteAttrRead2 (rt16) (arg0) "defaultTest" (a22)) →
    (a22 = .none) →
    (ConcreteAttrWrite (rt16) (rt23) (arg0) "testNames" (.none)) →
    (ConcreteMethodRead (rt23) (arg0) "createTests" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt5 rt16 rt23 rt28 k_2 k_3 arg0 m2 call4 a7 a9 m11 arg1 res13 call15 a18 a22 m25 call27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hp_8 hga_9 hgm_10 hbo_11 hcall_1 hp_15 hga_16 htr_17 hga_18 hp_19 hsa_20 hgm_21 hcall_2 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt10
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram_parseArgs_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 rt14 rt16 rt17 rt20 rt21 rt23 rt24 rt28 k_2 k_3 arg0 m2 .null call4 a7 a9 m11 .null arg1 res13 call15 a18 a22 m25 .null call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt18 : Rt) (rt29 : Rt) (rt30 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (g15 : Val) (call17 : Val) (a22 : Val) (m24 : Val) (a27 : Val) (call28 : Val) (a32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "catchbreak" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "installHandler" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg0) "testRunner" (a10)) →
    (a10 ≠ .none) →
    (ConcreteGlobalRead (rt8) f "isinstance" (g11)) →
    (ConcreteAttrRead2 (rt8) (arg0) "testRunner" (a14)) →
    (ConcreteGlobalRead (rt8) f "type" (g15)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [a14, g15])) ([]) (rt8) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteAttrRead2 (rt18) (arg0) "testRunner" (a22)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt18) (a22) "run" (m24)) →
    (ConcreteAttrRead2 (rt18) (arg0) "test" (a27)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [a27])) ([]) (rt18) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "result" (call28)) →
    (ConcreteAttrRead2 (rt30) (arg0) "exit" (a32)) →
    (ConcreteTruthy (rt30) (a32) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt8 rt18 rt29 rt30 k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g15 call17 a22 m24 a27 call28 a32 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hcall_0 hp_7 hga_8 hp_9 hlg_10 hga_11 hlg_12 hcall_1 hp_16 htr_17 hga_18 hp_19 hgm_20 hga_21 hcall_2 hp_25 hsa_26 hga_27 htr_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := rt13
  let rt20 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt26 := rt23
  let rt31 := rt30
  let rt34 := rt31
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_main_py_TestProgram_runTests_wp.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt16 rt18 rt20 rt21 rt23 rt26 rt29 rt30 rt31 rt34 k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g15 call17 a22 m24 .null a27 call28 a32
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt18 : Rt) (rt20 : Rt) (arg1 : Val) (g1 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (a10 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (call19 : Val) (a22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_all_magics" (g1)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) (arg1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (call7) "__dict__" (a10)) →
    (ConcreteContains (rt8) (a10) (arg1) true) →
    (ConcreteGlobalRead (rt8) f "delattr" (g13)) →
    (ConcreteGlobalRead (rt8) f "type" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0])) ([]) (rt8) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call17, arg1])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrRead2 (rt20) (arg0) "__dict__" (a22)) →
    (ConcreteContains (rt20) (a22) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt8 rt18 rt20 arg1 g1 g5 arg0 call7 a10 g13 g15 call17 call19 a22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hct_3 hlg_4 hcall_0 hp_8 hga_9 hct_10 hlg_11 hlg_12 hcall_1 hp_16 hcall_2 hp_20 hga_21 hct_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  let rt16 := rt14
  let rt21 := rt20
  let rt24 := rt21
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_mock_py_NonCallableMock___delattr___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt21 rt24 arg1 g1 g5 arg0 call7 a10 g13 g15 call17 call19 a22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_22)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (rt25 : Rt) (rt26 : Rt) (arg8 : Val) (arg10 : Val) (g3 : Val) (arg4 : Val) (call5 : Val) (g9 : Val) (arg6 : Val) (call11 : Val) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (arg7 : Val) (arg9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_mock_py__patch___init___code)) →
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
    (f.fast[10]? = some arg10) →
    (arg8 = .none) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg10) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_is_instance_mock" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "_is_instance_mock" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg6])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) false) →
    (ConcreteAttrWrite (rt12) (rt15) (arg0) "getter" (arg1)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "attribute" (arg2)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "new" (arg3)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "new_callable" (arg8)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "spec" (arg4)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "create" (arg5)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "has_local" (.bool false)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "spec_set" (arg6)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "autospec" (arg7)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "kwargs" (arg9)) →
    (ConcreteAttrWrite ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) (rt25) (arg0) "additional_patchers" (.ref (rt24).heap.size)) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "is_started" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 rt12 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt23 rt24 rt25 rt26 arg8 arg10 g3 arg4 call5 g9 arg6 call11 arg1 arg0 arg2 arg3 arg5 arg7 arg9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 htr_12 hlg_13 hcall_0 hp_17 htr_18 hlg_19 hcall_1 hp_23 htr_24 hsa_25 hsa_26 hsa_27 hsa_28 hsa_29 hsa_30 hsa_31 hsa_32 hsa_33 hsa_34 hsa_35 hsa_36
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_mock_py__patch___init___wp.2.2.2.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt23 rt24 rt25 rt26 arg8 arg10 g3 arg4 call5 g9 arg6 call11 arg1 arg0 arg2 arg3 arg5 arg7 arg9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_mock_py__patch_decorate_class_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "dir" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17at.w17at_Lib_unittest_mock_py__patch_decorate_class_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (dv1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_with_code k_3 k_4)) →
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
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }) with heap := ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }).heap.push (.cell (arg2)) }) = .ok dv1 rt2) →
    (dv1 ≠ .null) →
    (ConcreteAttrErr (rt2) (rt4) (dv1) "await_args" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 6 } (ev3) (rt4))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 rt4 k_3 k_4 arg0 arg1 arg2 dv1 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hgae_8
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_with_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_3 k_4 arg0 arg1 arg2 dv1 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_8)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt8 : Rt) (rt13 : Rt) (rt16 : Rt) (k_0 : Val) (arg1 : Val) (arg0 : Val) (g2 : Val) (g4 : Val) (callkw7 : Val) (g9 : Val) (a12 : Val) (a15 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__AsyncIterator___init___code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "iterator" (arg1)) →
    (ConcreteGlobalRead (rt1) f "NonCallableMock" (g2)) →
    (ConcreteGlobalRead (rt1) f "CodeType" (g4)) →
    (kwNames (k_0) (rt1) = .ok kw6 (rt1)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [g4])) (kw6) (rt1) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "inspect" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "CO_ITERABLE_COROUTINE" (a12)) →
    (ConcreteAttrWrite (rt8) (rt13) (callkw7) "co_flags" (a12)) →
    (ConcreteAttrRead2 (rt13) (arg0) "__dict__" (a15)) →
    (ConcreteSetItem (rt13) (rt16) (a15) (.str "__code__") (callkw7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt1 rt8 rt13 rt16 k_0 arg1 arg0 g2 g4 callkw7 g9 a12 a15 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hlg_4 hp_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hsa_13 hga_14 hsi_15
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__AsyncIterator___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt10 rt11 rt13 rt14 rt16 k_0 arg1 arg0 g2 g4 callkw7 g9 a12 a15 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_15)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_2 : Val) (ev1 : Val) (g3 : Val) (g8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__Call___eq___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "TypeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteGlobalRead (rt7) f "NotImplemented" (g8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (g8) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 rt5 rt7 k_2 ev1 g3 g8 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3 hlg_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__Call___eq___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 rt9 k_2 ev1 g3 g8
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg2 : Val) (arg0 : Val) (arg3 : Val) (arg5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__Call___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[5]? = some arg5) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_mock_name" (arg2)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_mock_parent" (arg3)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_mock_from_kall" (arg5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt1 rt2 rt3 arg2 arg0 arg3 arg5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__Call___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg2 arg0 arg3 arg5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__Call___new___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (6 < f.fast.size) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "len" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 6 } (ev4) (rt5))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 rt5 k_1 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hlge_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__Call___new___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (arg5 : Val) (arg2 : Val) (arg3 : Val) (arg6 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__SpecState___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "spec" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "ids" (arg5)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "spec_set" (arg2)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "parent" (arg3)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "instance" (arg6)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "name" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 arg1 arg0 arg5 arg2 arg3 arg6 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__SpecState___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 arg1 arg0 arg5 arg2 arg3 arg6 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt9 : Rt) (rt11 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (g5 : Val) (g7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__get_target_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "rsplit" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "TypeError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "ValueError" (g5)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "AttributeError" (g7)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok () rt9) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))).heap.size) (rt9) = .ok false rt11) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11)).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 rt9 rt11 arg0 ev1 g3 g5 g7 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hlg_2 hlg_3 hlg_4 hp_5 hp_6
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__get_target_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt9 rt11 arg0 ev1 g3 g5 g7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (arg2 : Val) (call4 : Val) (a8 : Val) (m10 : Val) (arg4 : Val) (call12 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__patch_dict___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "in_dict" (arg1)) →
    (ConcreteGlobalRead (rt1) f "dict" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg2])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "values" (call4)) →
    (ConcreteAttrRead2 (rt6) (arg0) "values" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "update" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg4])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "clear" (arg3)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_original" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt1 rt5 rt6 rt13 rt14 rt15 arg1 arg0 g2 arg2 call4 a8 m10 arg4 call12 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hlg_6 hcall_0 hp_10 hsa_11 hga_12 hgm_13 hcall_1 hp_17 hsa_18 hsa_19
  let rt3 := rt1
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__patch_dict___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt7 rt9 rt13 rt14 rt15 arg1 arg0 g2 arg2 call4 a8 m10 .null arg4 call12 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__patch_dict_decorate_class_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "dir" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py__patch_dict_decorate_class_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py_seal_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_mock_sealed" (.bool true) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_mock_py_seal_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt18 : Rt) (rt23 : Rt) (rt24 : Rt) (arg0 : Val) (g14 : Val) (a17 : Val) (g19 : Val) (a22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_result_py_TestResult___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "failfast" (.bool false)) →
    (ConcreteAttrWrite ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "failures" (.ref (rt1).heap.size)) →
    (ConcreteAttrWrite ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "errors" (.ref (rt2).heap.size)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "testsRun" (Val.int 0)) →
    (ConcreteAttrWrite ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) (rt5) (arg0) "skipped" (.ref (rt4).heap.size)) →
    (ConcreteAttrWrite ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }) (rt6) (arg0) "expectedFailures" (.ref (rt5).heap.size)) →
    (ConcreteAttrWrite ({ rt6 with heap := (rt6).heap.push (.list ([] : List Val).toArray) }) (rt7) (arg0) "unexpectedSuccesses" (.ref (rt6).heap.size)) →
    (ConcreteAttrWrite ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) (rt8) (arg0) "collectedDurations" (.ref (rt7).heap.size)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "shouldStop" (.bool false)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "buffer" (.bool false)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "tb_locals" (.bool false)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_stdout_buffer" (.none)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_stderr_buffer" (.none)) →
    (ConcreteGlobalRead (rt13) f "sys" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "stdout" (a17)) →
    (ConcreteAttrWrite (rt13) (rt18) (arg0) "_original_stdout" (a17)) →
    (ConcreteGlobalRead (rt18) f "sys" (g19)) →
    (ConcreteAttrRead2 (rt18) (g19) "stderr" (a22)) →
    (ConcreteAttrWrite (rt18) (rt23) (arg0) "_original_stderr" (a22)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_mirrorOutput" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 54) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt18 rt23 rt24 arg0 g14 a17 g19 a22 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hsa_4 hsa_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hsa_13 hlg_14 hga_15 hsa_16 hlg_17 hga_18 hsa_19 hsa_20
  let rt15 := rt13
  let rt16 := rt15
  let rt20 := rt18
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_result_py_TestResult___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt15 rt16 rt18 rt20 rt21 rt23 rt24 arg0 g14 a17 g19 a22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_20)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_result_py_TestResult_stop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "shouldStop" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_result_py_TestResult_stop_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt19 : Rt) (rt26 : Rt) (rt27 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (a14 : Val) (m16 : Val) (arg2 : Val) (call18 : Val) (a21 : Val) (m23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_runner_py_TextTestResult__write_status_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_SubTest" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead2 (rt6) (arg0) "_newline" (a10)) →
    (ConcreteTruthy (rt6) (a10) false) →
    (ConcreteAttrRead2 (rt6) (arg0) "stream" (a14)) →
    (ConcreteMethodRead (rt6) (a14) "writeln" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [arg2])) ([]) (rt6) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg0) "stream" (a21)) →
    (ConcreteMethodRead (rt19) (a21) "flush" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteAttrWrite (rt26) (rt27) (arg0) "_newline" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 rt19 rt26 rt27 g1 arg1 g3 call5 arg0 a10 a14 m16 arg2 call18 a21 m23 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 hp_9 htr_10 hga_11 htr_12 hga_13 hgm_14 hcall_1 hp_18 hga_19 hgm_20 hcall_2 hp_24 hsa_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt20 := rt19
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_runner_py_TextTestResult__write_status_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt19 rt20 rt22 rt26 rt27 g1 arg1 g3 call5 arg0 a10 a14 m16 .null arg2 call18 a21 m23 .null call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_runner_py_TextTestResult_printErrorList_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_theme" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_runner_py_TextTestResult_printErrorList_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_signals_py__InterruptHandler___call___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "signal" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_signals_py__InterruptHandler___call___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt8 : Rt) (rt11 : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_signals_py__InterruptHandler___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "called" (.bool false)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "original_handler" (arg1)) →
    (ConcreteGlobalRead (rt2) f "isinstance" (g3)) →
    (ConcreteGlobalRead (rt2) f "int" (g5)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1, g5])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "default_handler" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt1 rt2 rt8 rt11 k_1 arg0 arg1 g3 g5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hsa_11
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17au.w17au_Lib_unittest_signals_py__InterruptHandler___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt11 k_1 arg0 arg1 g3 g5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (arg0 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "_tests" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_removed_tests" (Val.int 0)) →
    (ConcreteMethodRead (rt2) (arg0) "addTests" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt1 rt2 rt7 arg0 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hgm_4 hcall_0 hp_8
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt7 arg0 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite__removeTestAtIndex_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_tests" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "TypeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite__removeTestAtIndex_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite_addTests_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite_addTests_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite_countTestCases_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_removed_tests" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite_countTestCases_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite_run_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "enumerate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_suite_py_BaseTestSuite_run_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_1 : Val) (arg3 : Val) (arg4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_util_py__common_shorten_repr_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) }).heap.push (.cell (arg4)) }) (rt2) f "tuple" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 k_0 k_1 arg3 arg4 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_unittest_util_py__common_shorten_repr_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_1 arg3 arg4 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (a5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractBasicAuthHandler___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "passwd" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "passwd" (a3)) →
    (ConcreteAttrRead2 (rt1) (a3) "add_password" (a5)) →
    (ConcreteAttrWrite (rt1) (rt6) (arg0) "add_password" (a5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt1 rt6 arg1 arg0 a3 a5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hga_4 hga_5 hsa_6
  let rt2 := rt1
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractBasicAuthHandler___init___wp.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 arg1 arg0 a3 a5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractBasicAuthHandler_retry_http_basic_auth_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "passwd" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractBasicAuthHandler_retry_http_basic_auth_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (a5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractDigestAuthHandler___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "passwd" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "passwd" (a3)) →
    (ConcreteAttrRead2 (rt1) (a3) "add_password" (a5)) →
    (ConcreteAttrWrite (rt1) (rt6) (arg0) "add_password" (a5)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "retried" (Val.int 0)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "nonce_count" (Val.int 0)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "last_nonce" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 22) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt1 rt6 rt7 rt8 rt9 arg1 arg0 a3 a5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hga_4 hga_5 hsa_6 hsa_7 hsa_8 hsa_9
  let rt2 := rt1
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractDigestAuthHandler___init___wp.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 rt7 rt8 rt9 arg1 arg0 a3 a5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractDigestAuthHandler_reset_retry_count_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "retried" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractDigestAuthHandler_reset_retry_count_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractDigestAuthHandler_retry_http_digest_auth_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 k_2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_AbstractDigestAuthHandler_retry_http_digest_auth_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth_update_authenticated_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth_update_authenticated_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (k_7 : Val) (k_8 : Val) (k_9 : Val) (k_10 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_HTTPRedirectHandler_redirect_request_code k_6 k_7 k_8 k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get_method" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 k_6 k_7 k_8 k_9 k_10 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_HTTPRedirectHandler_redirect_request_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 k_7 k_8 k_9 k_10 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (rt10 : Rt) (rt12 : Rt) (rt14 : Rt) (rt16 : Rt) (rt18 : Rt) (rt20 : Rt) (rt22 : Rt) (g1 : Val) (res3 : Val) (arg0 : Val) (mp7 : Val) (mp11 : Val) (mp15 : Val) (mp19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_OpenerDirector___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "__version__" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "Python-urllib/%s") (g1) (res3)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "User-agent", res3] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "User-agent", res3] : List Val).toArray) }).heap.push (.list ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) (rt5) (arg0) "addheaders" (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "User-agent", res3] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrWrite ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }) (rt6) (arg0) "handlers" (.ref (rt5).heap.size)) →
    (mkDict (rt6) = .ok mp7 rt8) →
    (ConcreteAttrWrite (rt8) (rt10) (arg0) "handle_open" (mp7)) →
    (mkDict (rt10) = .ok mp11 rt12) →
    (ConcreteAttrWrite (rt12) (rt14) (arg0) "handle_error" (mp11)) →
    (mkDict (rt14) = .ok mp15 rt16) →
    (ConcreteAttrWrite (rt16) (rt18) (arg0) "process_response" (mp15)) →
    (mkDict (rt18) = .ok mp19 rt20) →
    (ConcreteAttrWrite (rt20) (rt22) (arg0) "process_request" (mp19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 29) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt5 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 g1 res3 arg0 mp7 mp11 mp15 mp19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hp_3 hsa_4 hsa_5 hp_6 hsa_8 hp_9 hsa_11 hp_12 hsa_14 hp_15 hsa_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt9 := rt8
  let rt13 := rt12
  let rt17 := rt16
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_OpenerDirector___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt6 rt8 rt9 rt10 rt12 rt13 rt14 rt16 rt17 rt18 rt20 rt21 rt22 g1 res3 arg0 mp7 mp11 mp15 mp19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) hp_6 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) hp_9 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) hp_12 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14) hp_15 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_17)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_OpenerDirector__call_chain_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_OpenerDirector__call_chain_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_Request___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "full_url" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_Request___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_urlcleanup_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_url_tempfiles" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17av.w17av_Lib_urllib_request_py_urlcleanup_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_AbstractHTTPHandler___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_debuglevel" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_AbstractHTTPHandler___init___wp.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (mp1 : Val) (arg0 : Val) (mp5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_CacheFTPHandler___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "cache" (mp1)) →
    (mkDict (rt4) = .ok mp5 rt6) →
    (ConcreteAttrWrite (rt6) (rt8) (arg0) "timeout" (mp5)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "soonest" (Val.int 0)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "delay" (Val.int 60)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "max_conns" (Val.int 16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 rt4 rt6 rt8 rt9 rt10 rt11 mp1 arg0 mp5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_3 hp_4 hsa_6 hsa_7 hsa_8 hsa_9
  let rt3 := rt2
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_CacheFTPHandler___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 rt6 rt7 rt8 rt9 rt10 rt11 mp1 arg0 mp5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) hp_4 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt22 : Rt) (rt29 : Rt) (rt34 : Rt) (arg1 : Val) (arg3 : Val) (arg4 : Val) (m2 : Val) (arg5 : Val) (call4 : Val) (arg6 : Val) (arg0 : Val) (a7 : Val) (m9 : Val) (call11 : Val) (a14 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (a24 : Val) (res25 : Val) (a28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_CacheFTPHandler_connect_ftp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "/") "join" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg3, arg4, call4, arg6] : List Val).toArray) }) (arg0) "cache" (a7)) →
    (ConcreteMethodRead ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg3, arg4, call4, arg6] : List Val).toArray) }) (a7) "get" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.ref (rt5).heap.size])) ([]) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg3, arg4, call4, arg6] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (8 < f.fast.size) →
    (call11 ≠ .none) →
    (ConcreteAttrRead2 (rt12) (call11) "keepalive" (a14)) →
    (ConcreteTruthy (rt12) (a14) true) →
    (ConcreteGlobalRead (rt12) f "time" (g17)) →
    (ConcreteAttrRead2 (rt12) (g17) "time" (a20)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [])) ([]) (rt12) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrRead2 (rt22) (arg0) "delay" (a24)) →
    (ConcreteBinOp2 (rt22) 0 (call21) (a24) (res25)) →
    (ConcreteAttrRead2 (rt22) (arg0) "timeout" (a28)) →
    (ConcreteSetItem (rt22) (rt29) (a28) (.ref (rt5).heap.size) (res25)) →
    (ConcreteMethodRead (rt29) (arg0) "check_cache" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (call11) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt5 rt12 rt22 rt29 rt34 arg1 arg3 arg4 m2 arg5 call4 arg6 arg0 a7 m9 call11 a14 g17 a20 call21 a24 res25 a28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hga_12 hgm_13 hcall_1 hp_17 hp_18 hp_19 hga_20 htr_21 hlg_22 hga_23 hcall_2 hp_27 hga_28 hbo_29 hga_30 hsi_31 hgm_32 hcall_3 hp_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := { rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg3, arg4, call4, arg6] : List Val).toArray) }
  let rt8 := rt6
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt19 := rt18
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_CacheFTPHandler_connect_ftp_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 rt13 rt16 rt18 rt19 rt22 rt23 rt26 rt27 rt29 rt30 rt34 arg1 arg3 arg4 m2 .null arg5 call4 arg6 arg0 a7 m9 .null call11 a14 g17 a20 call21 a24 res25 a28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (mod1 : Val) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_HTTPCookieProcessor___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "http.cookiejar" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "cookiejar" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt2 rt3 mod1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hp_4 hsa_5
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_HTTPCookieProcessor___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 mod1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (arg1 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (arg2 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_HTTPSHandler___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg1 ≠ .none) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "AbstractHTTPHandler" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (arg2 ≠ .none) →
    (arg3 = .none) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_context" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt7 rt8 arg1 g1 m4 arg0 call6 arg2 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hgm_7 hcall_0 hp_11 hp_12 hp_13 hsa_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_HTTPSHandler___init___wp.2.2.2.2.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 arg1 g1 m4 .null arg0 call6 arg2 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py__proxy_bypass_winreg_override_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "fnmatch" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "fnmatch" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt4) (rt6) f "_splitport" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 8 } (ev5) (rt6))
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 mod1 impv3 ev5 h0 hc hip hst hown hrec hexc him_0 hlz_1 hif_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py__proxy_bypass_winreg_override_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 mod1 impv3 ev5
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_1) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_2) hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt13 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_ftpwrapper___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "user" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "passwd" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "host" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "port" (arg4)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "dirs" (arg5)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "timeout" (arg6)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "refcount" (Val.int 0)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "keepalive" (arg7)) →
    (ConcreteMethodRead (rt8) (arg0) "init" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt13 arg1 arg0 arg2 arg3 arg4 arg5 arg6 arg7 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hsa_13 hsa_14 hsa_15 hgm_16 hcall_0 hp_20
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_ftpwrapper___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt13 arg1 arg0 arg2 arg3 arg4 arg5 arg6 arg7 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_ftpwrapper_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "keepalive" (.bool false) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_ftpwrapper_close_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (rt8 : Rt) (rt9 : Rt) (rt22 : Rt) (rt33 : Rt) (rt40 : Rt) (rt47 : Rt) (mod1 : Val) (arg0 : Val) (m5 : Val) (call7 : Val) (a11 : Val) (m13 : Val) (a16 : Val) (a18 : Val) (a20 : Val) (call21 : Val) (a24 : Val) (m26 : Val) (a29 : Val) (a31 : Val) (call32 : Val) (m35 : Val) (a38 : Val) (call39 : Val) (a42 : Val) (m44 : Val) (call46 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_ftpwrapper_init_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "ftplib" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "busy" (Val.int 0)) →
    (ConcreteMethodRead (rt3) (mod1) "FTP" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) (rt3) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "ftp" (call7)) →
    (ConcreteAttrRead2 (rt9) (arg0) "ftp" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "connect" (m13)) →
    (ConcreteAttrRead2 (rt9) (arg0) "host" (a16)) →
    (ConcreteAttrRead2 (rt9) (arg0) "port" (a18)) →
    (ConcreteAttrRead2 (rt9) (arg0) "timeout" (a20)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [a16, a18, a20])) ([]) (rt9) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrRead2 (rt22) (arg0) "ftp" (a24)) →
    (ConcreteMethodRead (rt22) (a24) "login" (m26)) →
    (ConcreteAttrRead2 (rt22) (arg0) "user" (a29)) →
    (ConcreteAttrRead2 (rt22) (arg0) "passwd" (a31)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [a29, a31])) ([]) (rt22) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteMethodRead (rt33) (.str "/") "join" (m35)) →
    (ConcreteAttrRead2 (rt33) (arg0) "dirs" (a38)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [a38])) ([]) (rt33) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt40) (arg0) "ftp" (a42)) →
    (ConcreteMethodRead (rt40) (a42) "cwd" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [call39])) ([]) (rt40) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt2 rt3 rt8 rt9 rt22 rt33 rt40 rt47 mod1 arg0 m5 call7 a11 m13 a16 a18 a20 call21 a24 m26 a29 a31 call32 m35 a38 call39 a42 m44 call46 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hsa_3 hgm_4 hcall_0 hp_8 hsa_9 hga_10 hgm_11 hga_12 hga_13 hga_14 hcall_1 hp_18 hga_19 hgm_20 hga_21 hga_22 hcall_2 hp_26 hgm_27 hga_28 hcall_3 hp_32 hp_33 hga_34 hgm_35 hcall_4 hp_39
  let rt4 := rt3
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  let rt17 := rt15
  let rt19 := rt17
  let rt23 := rt22
  let rt25 := rt23
  let rt28 := rt25
  let rt30 := rt28
  let rt34 := rt33
  let rt37 := rt34
  let rt41 := rt40
  let rt43 := rt41
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_ftpwrapper_init_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt8 rt9 rt10 rt12 rt15 rt17 rt19 rt22 rt23 rt25 rt28 rt30 rt33 rt34 rt37 rt40 rt41 rt43 rt47 mod1 arg0 m5 .null call7 a11 m13 .null a16 a18 a20 call21 a24 m26 .null a29 a31 call32 m35 .null a38 call39 a42 m44 .null call46
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 hp_33 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_getproxies_environment_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt5) f "os" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 6 } (ev4) (rt5))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 rt5 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hp_3 hlge_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_getproxies_environment_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_getproxies_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt5) f "os" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 6 } (ev4) (rt5))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 rt5 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hp_3 hlge_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_getproxies_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg1 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_proxy_bypass_environment_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (.str "no") (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2))) f "KeyError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 rt5 rt7 arg1 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hboe_2 hlg_3 hp_4 hp_5
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_proxy_bypass_environment_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg1 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg1 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_proxy_bypass_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (.str "no") (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2))) f "KeyError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 rt5 rt7 arg1 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hboe_2 hlg_3 hp_4 hp_5
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 19 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_request_py_proxy_bypass_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg1 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_Entry_allowance_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "rulelines" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgae_3
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_Entry_allowance_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_3)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_Entry_applies_to_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 22 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_Entry_applies_to_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (arg0 : Val) (mp2 : Val) (m11 : Val) (arg1 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_RobotFileParser___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "entries" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (mkDict (rt1) = .ok mp2 rt3) →
    (ConcreteAttrWrite (rt3) (rt5) (arg0) "groups" (mp2)) →
    (ConcreteAttrWrite ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }) (rt6) (arg0) "sitemaps" (.ref (rt5).heap.size)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "default_entry" (.none)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "disallow_all" (.bool false)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "allow_all" (.bool false)) →
    (ConcreteMethodRead (rt9) (arg0) "set_url" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "last_checked" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt1 rt3 rt5 rt6 rt7 rt8 rt9 rt14 rt15 arg0 mp2 m11 arg1 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hp_3 hsa_5 hsa_6 hsa_7 hsa_8 hsa_9 hgm_10 hcall_0 hp_14 hsa_15
  let rt4 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_RobotFileParser___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt14 rt15 arg0 mp2 m11 .null arg1 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) hp_3 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_RobotFileParser__add_entry_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "entries" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_RobotFileParser__add_entry_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_RobotFileParser_set_url_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "url" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 k_1 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_RobotFileParser_set_url_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt14 : Rt) (rt20 : Rt) (rt22 : Rt) (rt23 : Rt) (rt30 : Rt) (rt35 : Rt) (rt40 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (arg1 : Val) (a12 : Val) (call13 : Val) (a16 : Val) (arg0 : Val) (a18 : Val) (call19 : Val) (call21 : Val) (a25 : Val) (a27 : Val) (res28 : Val) (a32 : Val) (a34 : Val) (a37 : Val) (a39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_merge_entries_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Entry" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "list" (g5)) →
    (ConcreteGlobalRead (rt4) f "filter" (g7)) →
    (ConcreteGlobalRead (rt4) f "set" (g9)) →
    (ConcreteAttrRead2 (rt4) (arg1) "useragents" (a12)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a12])) ([]) (rt4) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (call13) "__contains__" (a16)) →
    (ConcreteAttrRead2 (rt14) (arg0) "useragents" (a18)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a16, a18])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrWrite (rt22) (rt23) (call3) "useragents" (call21)) →
    (ConcreteAttrRead2 (rt23) (arg0) "rulelines" (a25)) →
    (ConcreteAttrRead2 (rt23) (arg1) "rulelines" (a27)) →
    (ConcreteBinOp2 (rt23) 0 (a25) (a27) (res28)) →
    (ConcreteAttrWrite (rt23) (rt30) (call3) "rulelines" (res28)) →
    (ConcreteAttrRead2 (rt30) (arg1) "delay" (a32)) →
    (a32 = .none) →
    (ConcreteAttrRead2 (rt30) (arg0) "delay" (a34)) →
    (ConcreteAttrWrite (rt30) (rt35) (call3) "delay" (a34)) →
    (ConcreteAttrRead2 (rt35) (arg1) "req_rate" (a37)) →
    (a37 = .none) →
    (ConcreteAttrRead2 (rt35) (arg0) "req_rate" (a39)) →
    (ConcreteAttrWrite (rt35) (rt40) (call3) "req_rate" (a39)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (call3) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt4 rt14 rt20 rt22 rt23 rt30 rt35 rt40 g1 call3 g5 g7 g9 arg1 a12 call13 a16 arg0 a18 call19 call21 a25 a27 res28 a32 a34 a37 a39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hlg_9 hlg_10 hga_11 hcall_1 hp_15 hga_16 hga_17 hcall_2 hp_21 hcall_3 hp_25 hsa_26 hga_27 hga_28 hbo_29 hsa_30 hga_31 hp_32 hga_33 hsa_34 hga_35 hp_36 hga_37 hsa_38
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt15 := rt14
  let rt17 := rt15
  let rt24 := rt23
  let rt26 := rt24
  let rt29 := rt26
  let rt31 := rt30
  let rt33 := rt31
  let rt36 := rt35
  let rt38 := rt36
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_merge_entries_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt15 rt17 rt20 rt22 rt23 rt24 rt26 rt29 rt30 rt31 rt33 rt35 rt36 rt38 rt40 g1 call3 g5 g7 g9 arg1 a12 call13 a16 arg0 a18 call19 call21 a25 a27 res28 a32 a34 a37 a39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) hp_36 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_translate_pattern_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_urllib_robotparser_py_translate_pattern_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt13 : Rt) (rt20 : Rt) (arg0 : Val) (g2 : Val) (arg1 : Val) (g4 : Val) (g6 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py_Wave_read___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_i_opened_the_file" (.none)) →
    (ConcreteGlobalRead (rt1) f "isinstance" (g2)) →
    (ConcreteGlobalRead (rt1) f "bytes" (g4)) →
    (ConcreteGlobalRead (rt1) f "str" (g6)) →
    (ConcreteGlobalRead (rt1) f "os" (g8)) →
    (ConcreteAttrRead2 (rt1) (g8) "PathLike" (a11)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1, .ref (rt1).heap.size])) ([]) ({ rt1 with heap := (rt1).heap.push (.tuple ([g4, g6, a11] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) false) →
    (ConcreteMethodRead (rt13) (arg0) "initfp" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg1])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt1 rt13 rt20 arg0 g2 arg1 g4 g6 g8 a11 call12 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hlg_4 hlg_5 hlg_6 hga_7 hcall_0 hp_11 htr_12 hgm_13 hcall_1 hp_17
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py_Wave_read___init___wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt10 rt13 rt15 rt16 rt20 arg0 g2 arg1 g4 g6 g8 a11 call12 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py_Wave_read_initfp_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_convert" (.none) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py_Wave_read_initfp_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py__Chunk___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "closed" (.bool false) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py__Chunk___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py__byteswap_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "bytearray" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17aw.w17aw_Lib_wave_py__byteswap_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val) (a3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_read_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_file" (.none)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_i_opened_the_file" (a3)) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt1) (a3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt1 arg0 a3 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hga_2 hp_3 htr_4
  let rt2 := rt1
  let rt5 := rt2
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_read_close_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt5 arg0 a3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_read_rewind_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_data_seek_needed" (Val.int 1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_soundpos" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt1 rt2 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_read_rewind_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt13 : Rt) (rt20 : Rt) (arg0 : Val) (g2 : Val) (arg1 : Val) (g4 : Val) (g6 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_i_opened_the_file" (.none)) →
    (ConcreteGlobalRead (rt1) f "isinstance" (g2)) →
    (ConcreteGlobalRead (rt1) f "bytes" (g4)) →
    (ConcreteGlobalRead (rt1) f "str" (g6)) →
    (ConcreteGlobalRead (rt1) f "os" (g8)) →
    (ConcreteAttrRead2 (rt1) (g8) "PathLike" (a11)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1, .ref (rt1).heap.size])) ([]) ({ rt1 with heap := (rt1).heap.push (.tuple ([g4, g6, a11] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) false) →
    (ConcreteMethodRead (rt13) (arg0) "initfp" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg1])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt1 rt13 rt20 arg0 g2 arg1 g4 g6 g8 a11 call12 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hlg_4 hlg_5 hlg_6 hga_7 hcall_0 hp_11 htr_12 hgm_13 hcall_1 hp_17
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt15 := rt13
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write___init___wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt10 rt13 rt15 rt16 rt20 arg0 g2 arg1 g4 g6 g8 a11 call12 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (a2 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_file" (.none)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_i_opened_the_file" (a7)) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt5) (a7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt5 arg0 a2 a7 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hsa_3 hga_4 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_close_wp.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt6 rt9 arg0 a2 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_6)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard90_bridge_count : Nat := 75
def shard90_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard90_bridge_thm : shard90_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-90"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["libBridgesExt_shard_90"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (40 ok, 35 err; 52 pure, 23 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt90.lean"
    status := .proven
    prop := ``shard90_bridge_spec
    thm := some ``shard90_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt90
