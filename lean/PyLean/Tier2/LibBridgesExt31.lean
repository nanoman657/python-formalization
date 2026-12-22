import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave17ad
import PyLean.Bytecode.Wave17ae
import PyLean.Bytecode.Wave17af
import PyLean.Bytecode.Wave17ag
import PyLean.Bytecode.Wave17ah

/-!
PyLean.Tier2.LibBridgesExt31 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 31, 58 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt31

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__adapters_py_Message___getitem___code)) →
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
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "__getitem__" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (call11 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13 hp_14 hp_15
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__adapters_py_Message___getitem___wp.2.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 hp_14 hp_15

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt14 : Rt) (rt16 : Rt) (cf2 : Val) (g3 : Val) (arg0 : Val) (g5 : Val) (dv7 : Val) (sup9 : Val) (sa11 : Val) (call13 : Val) (arg1 : Val) (call15 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__collections_py_FreezableDefaultDict___missing___code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g5)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv7 rt8) →
    (dv7 ≠ .null) →
    (ConcreteExtCall ext (g5) ((if (8 &&& 2 != 0) || (g5 == .cls "super") then [dv7, arg0] else [])) ([]) (rt8) (rt10) (sup9)) →
    (ConcreteAttrRead (rt10) (sup9) "__missing__" (sa11)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [arg0, .str "_frozen", sa11])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (call13) ((withSelf (.null) [arg1])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt8 rt10 rt14 rt16 cf2 g3 arg0 g5 dv7 sup9 sa11 call13 arg1 call15 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14 hcall_2 hp_18
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__collections_py_FreezableDefaultDict___missing___wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt16 cf2 g3 arg0 g5 dv7 sup9 sa11 call13 arg1 call15 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (arg0 : Val) (g1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__itertools_py_always_iterable_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "iter" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [k_1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt4 k_1 arg0 g1 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__itertools_py_always_iterable_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 k_1 arg0 g1 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__itertools_py_bucket___getitem___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_validator" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    (ConcreteMethodRead (rt5) (arg0) "_get_values" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [arg1])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt5 rt12 k_1 arg0 m2 arg1 call4 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 htr_7 hgm_8 hcall_1 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_metadata__itertools_py_bucket___getitem___wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt12 k_1 arg0 m2 .null arg1 call4 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_resources__common_py__tempfile_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_GeneratorContextManager" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [dv5, arg0, arg1])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hp_11
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_resources__common_py__tempfile_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt22 : Rt) (rt24 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (m16 : Val) (m19 : Val) (call21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_resources__common_py__write_contents_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "joinpath" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [a5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt7) (arg1) "is_dir" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) false) →
    (ConcreteMethodRead (rt12) (call6) "write_bytes" (m16)) →
    (ConcreteMethodRead (rt12) (arg1) "read_bytes" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [])) ([]) (rt12) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [call21])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (call6) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt7 rt12 rt22 rt24 arg0 m2 arg1 a5 call6 m9 call11 m16 m19 call21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 htr_14 hgm_15 hgm_16 hcall_2 hp_20 hcall_3 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt7
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_resources__common_py__write_contents_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt8 rt12 rt14 rt15 rt18 rt22 rt24 arg0 m2 .null arg1 a5 call6 m9 .null call11 m16 .null m19 .null call21 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_24

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_resources_readers_py__ensure_traversable_code k_2)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 k_2 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_importlib_resources_readers_py__ensure_traversable_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 k_2 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_connection_py_SocketListener_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_socket" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "close" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg0) "_unlink" (a9)) →
    (1 < f.fast.size) →
    (a9 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hga_7 hp_8 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_connection_py_SocketListener_close_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt8 arg0 a2 m4 .null call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 hp_9

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (g1 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_context_py_BaseContext_freeze_support_code k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [g3, .str "frozen", .bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt6 k_2 k_3 k_4 g1 g3 call5 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_context_py_BaseContext_freeze_support_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 k_2 k_3 k_4 g1 g3 call5
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (cf2 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_context_py_DefaultContext_get_context_code)) →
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
    (arg1 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_actual_context" (a4)) →
    (a4 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_actual_context" (a6)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 12) f none rt = .ok (a6) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt cf2 arg1 arg0 a4 a6 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hga_6 hp_7 hga_8
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_context_py_DefaultContext_get_context_wp.2.2.2.2) P (concreteOM P) f rt rt3 rt5 cf2 arg1 arg0 a4 a6 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_8)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g7 : Val) (res9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_context_py__get_platform_default_context_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "reduction" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "HAVE_SEND_HANDLE" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_concrete_contexts" (g7)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((g7)) ((.str "spawn")) (res9)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (res9) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt k_1 g1 a4 g7 res9 h0 hc hip hst hown hrec hexc hlg_0 hga_1 htr_2 hlg_3 hbo_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17ad.w17ad_Lib_multiprocessing_context_py__get_platform_default_context_wp.2) P (concreteOM P) f rt rt2 rt3 rt6 rt8 rt10 k_1 g1 a4 g7 res9
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_4)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt18 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg4 : Val) (arg5 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (a16 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_pool_py_Pool_apply_async_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_running" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "ApplyResult" (g6)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [arg0, arg4, arg5])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteAttrRead (rt9) (arg0) "_taskqueue" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "put" (m13)) →
    (ConcreteAttrRead (rt9) (call8) "_job" (a16)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [.ref ({ { rt9 with heap := (rt9).heap.push (.tuple ([a16, Val.int 0, arg1, arg2, arg3] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple ([a16, Val.int 0, arg1, arg2, arg3] : List Val).toArray) }).heap.push (.list ([.ref (rt9).heap.size] : List Val).toArray) }).heap.size])) ([]) ({ { { rt9 with heap := (rt9).heap.push (.tuple ([a16, Val.int 0, arg1, arg2, arg3] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple ([a16, Val.int 0, arg1, arg2, arg3] : List Val).toArray) }).heap.push (.list ([.ref (rt9).heap.size] : List Val).toArray) } with heap := ({ { rt9 with heap := (rt9).heap.push (.tuple ([a16, Val.int 0, arg1, arg2, arg3] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple ([a16, Val.int 0, arg1, arg2, arg3] : List Val).toArray) }).heap.push (.list ([.ref (rt9).heap.size] : List Val).toArray) }).heap.push (.tuple ([.ref ({ rt9 with heap := (rt9).heap.push (.tuple ([a16, Val.int 0, arg1, arg2, arg3] : List Val).toArray) }).heap.size, .none] : List Val).toArray) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 27) f none rt = .ok (call8) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt5 rt9 rt18 arg0 m2 call4 g6 arg4 arg5 call8 a11 m13 a16 arg1 arg2 arg3 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hlg_11 hcall_1 hp_15 hp_16 hga_17 hgm_18 hga_19 hcall_2 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  let rt12 := rt10
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_pool_py_Pool_apply_async_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt15 rt18 arg0 m2 .null call4 g6 arg4 arg5 call8 a11 m13 .null a16 arg1 arg2 arg3 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_23

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_pool_py__PoolCache___delitem___code)) →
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
    (ConcreteAttrRead (rt8) (sup7) "__delitem__" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (arg0) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13 htr_14
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_pool_py__PoolCache___delitem___wp.2.1) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_popen_fork_py_Popen__send_signal_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "returncode" (a2)) →
    (a2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_popen_fork_py_Popen__send_signal_wp.2.2) P (concreteOM P) f rt rt1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_popen_fork_py_Popen_wait_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "returncode" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "returncode" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P f rt k_1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_popen_fork_py_Popen_wait_wp.2.1) P (concreteOM P) f rt rt1 rt3 k_1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_popen_forkserver_py_Popen_poll_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "returncode" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "returncode" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt k_1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_popen_forkserver_py_Popen_poll_wp.2) P (concreteOM P) f rt rt1 rt3 k_1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt16 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (m8 : Val) (m11 : Val) (arg0 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_reduction_py_DupFd_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "context" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get_spawning_popen" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (call5 ≠ .none) →
    (ConcreteMethodRead (rt6) (call5) "DupFd" (m8)) →
    (ConcreteMethodRead (rt6) (call5) "duplicate_for_child" (m11)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [arg0])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt6 rt14 rt16 k_1 g1 a4 call5 m8 m11 arg0 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hp_8 hgm_9 hgm_10 hcall_1 hp_14 hcall_2 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave17ae.w17ae_Lib_multiprocessing_reduction_py_DupFd_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt14 rt16 k_1 g1 a4 call5 m8 .null m11 .null arg0 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_resource_tracker_py_ResourceTracker__check_alive_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "write" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fd" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_make_probe_message" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [a6, call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.bool true) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt11 rt13 g1 a4 arg0 a6 m8 call10 call12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hgm_4 hcall_0 hp_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_resource_tracker_py_ResourceTracker__check_alive_wp.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt7 rt11 rt13 g1 a4 arg0 a6 m8 .null call10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_6 : Val) (k_9 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_resource_tracker_py_ResourceTracker__make_probe_message_code k_6 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_use_simple_format" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.bytes [80, 82, 79, 66, 69, 58, 48, 58, 110, 111, 111, 112, 10]) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P f rt k_6 k_9 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_resource_tracker_py_ResourceTracker__make_probe_message_wp.2.1) P (concreteOM P) f rt rt1 rt4 k_6 k_9 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (rt16 : Rt) (k_0 : Val) (k_1 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (callkw9 : Val) (m12 : Val) (arg2 : Val) (callkw15 : Val) (kw8 : List String) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_resource_tracker_py_ResourceTracker__stop_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "acquire" (m6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw8 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.bool false])) (kw8) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg0) "_stop_locked" (m12)) →
    (kwNames (k_0) (rt10) = .ok kw14 (rt10)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [arg2])) (kw14) (rt10) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (callkw9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt10 rt16 k_0 k_1 arg1 arg0 a4 m6 callkw9 m12 arg2 callkw15 kw8 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hga_4 hgm_5 hp_6 hcall_0 hp_10 hp_11 hgm_12 hp_13 hcall_1 hp_17 htr_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt10
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_resource_tracker_py_ResourceTracker__stop_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt10 rt11 rt16 rt18 k_0 k_1 arg1 arg0 a4 m6 .null callkw9 m12 .null arg2 callkw15 kw8 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_shared_memory_py_SharedMemory_name_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_USE_POSIX" (g3)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt k_2 arg0 a2 g3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_shared_memory_py_SharedMemory_name_wp.2.1) P (concreteOM P) f rt rt1 rt4 rt6 k_2 arg0 a2 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (k_3 : Val) (k_4 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_Array_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "RawArray" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (((((if pyIs (rt4) (arg2) (.bool false) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 k_3 k_4 g1 arg0 arg1 call3 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_Array_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 k_3 k_4 g1 arg0 arg1 call3 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt21 : Rt) (rt31 : Rt) (rt37 : Rt) (rt39 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (g8 : Val) (arg1 : Val) (g10 : Val) (call12 : Val) (res16 : Val) (g18 : Val) (call20 : Val) (g22 : Val) (a25 : Val) (g26 : Val) (a29 : Val) (call30 : Val) (g32 : Val) (a35 : Val) (call36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_RawArray_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "typecode_to_type" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "isinstance" (g8)) →
    (ConcreteGlobalRead (rt7) f "int" (g10)) →
    (ConcreteExtCall ext (g8) ((withSelf (.null) [arg1, g10])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteBinOp (rt13) 5 ((call6)) ((arg1)) (res16)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "_new_value" (g18)) →
    (ConcreteExtCall ext (g18) ((withSelf (.null) [res16])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "ctypes" (g22)) →
    (ConcreteAttrRead (rt21) (g22) "memset" (a25)) →
    (ConcreteGlobalRead (rt21) f "ctypes" (g26)) →
    (ConcreteAttrRead (rt21) (g26) "addressof" (a29)) →
    (ConcreteExtCall ext (a29) ((withSelf (.null) [call20])) ([]) (rt21) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteGlobalRead (rt31) f "ctypes" (g32)) →
    (ConcreteAttrRead (rt31) (g32) "sizeof" (a35)) →
    (ConcreteExtCall ext (a35) ((withSelf (.null) [call20])) ([]) (rt31) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall ext (a25) ((withSelf (.null) [call30, Val.int 0, call36])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 39) f none rt = .ok (call20) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt7 rt13 rt21 rt31 rt37 rt39 g1 m4 arg0 call6 g8 arg1 g10 call12 res16 g18 call20 g22 a25 g26 a29 call30 g32 a35 call36 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hbo_16 hp_17 hlg_18 hcall_2 hp_22 hp_23 hlg_24 hga_25 hlg_26 hga_27 hcall_3 hp_31 hlg_32 hga_33 hcall_4 hp_37 hcall_5 hp_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt23 := rt21
  let rt24 := rt23
  let rt27 := rt24
  let rt28 := rt27
  let rt33 := rt31
  let rt34 := rt33
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_RawArray_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt27 rt28 rt31 rt33 rt34 rt37 rt39 g1 m4 .null arg0 call6 g8 arg1 g10 call12 res16 g18 call20 g22 a25 g26 a29 call30 g32 a35 call36 call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_37 (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_41

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (arg0 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_make_property_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "prop_cache" (g1)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((g1)) ((arg0)) (res3)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (res3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt g1 arg0 res3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_make_property_wp.1) P (concreteOM P) f rt rt2 rt4 g1 arg0 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_2)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g15 : Val) (a18 : Val) (a20 : Val) (a22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_reduce_ctype_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "assert_spawning" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "isinstance" (g5)) →
    (ConcreteGlobalRead (rt4) f "ctypes" (g7)) →
    (ConcreteAttrRead (rt4) (g7) "Array" (a10)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg0, a10])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteGlobalRead (rt12) f "rebuild_ctype" (g15)) →
    (ConcreteAttrRead (rt12) (arg0) "_type_" (a18)) →
    (ConcreteAttrRead (rt12) (arg0) "_wrapper" (a20)) →
    (ConcreteAttrRead (rt12) (arg0) "_length_" (a22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.ref ({ rt12 with heap := (rt12).heap.push (.tuple ([a18, a20, a22] : List Val).toArray) }).heap.size) { { { rt12 with heap := (rt12).heap.push (.tuple ([a18, a20, a22] : List Val).toArray) } with heap := ({ rt12 with heap := (rt12).heap.push (.tuple ([a18, a20, a22] : List Val).toArray) }).heap.push (.tuple ([g15, .ref (rt12).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt12 with heap := (rt12).heap.push (.tuple ([a18, a20, a22] : List Val).toArray) } with heap := ({ rt12 with heap := (rt12).heap.push (.tuple ([a18, a20, a22] : List Val).toArray) }).heap.push (.tuple ([g15, .ref (rt12).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt4 rt12 g1 arg0 call3 g5 g7 a10 call11 g15 a18 a20 a22 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hlg_7 hga_8 hcall_1 hp_12 htr_13 hlg_14 hga_15 hga_16 hga_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_reduce_ctype_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt17 rt19 rt21 g1 arg0 call3 g5 g7 a10 call11 g15 a18 a20 a22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt18 : Rt) (rt24 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (arg2 : Val) (g11 : Val) (g13 : Val) (a16 : Val) (call17 : Val) (g21 : Val) (arg1 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_synchronized_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SynchronizedBase" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteTruthy (rt6) (arg2) true) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g11)) →
    (ConcreteGlobalRead (rt6) f "ctypes" (g13)) →
    (ConcreteAttrRead (rt6) (g13) "_SimpleCData" (a16)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [arg0, a16])) ([]) (rt6) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) true) →
    (ConcreteGlobalRead (rt18) f "Synchronized" (g21)) →
    (ConcreteExtCall ext (g21) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt18) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 26) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt6 rt18 rt24 g1 arg0 g3 call5 arg2 g11 g13 a16 call17 g21 arg1 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 htr_10 hp_11 hlg_12 hlg_13 hga_14 hcall_1 hp_18 htr_19 hlg_20 hcall_2 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_sharedctypes_py_synchronized_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt20 rt22 rt24 g1 arg0 g3 call5 arg2 g11 g13 a16 call17 g21 arg1 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_24

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (g1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_spawn_py__check_not_importing_main_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "process" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "current_process" (a6)) →
    (ConcreteExtCall ext (a6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [call7, .str "_inheriting", .bool false])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt8 rt10 g1 g3 a6 call7 call9 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hga_2 hcall_0 hp_6 hcall_1 hp_10 htr_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17af.w17af_Lib_multiprocessing_spawn_py__check_not_importing_main_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 g1 g3 a6 call7 call9
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_10 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (g1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_multiprocessing_util_py__close_stdin_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "stdin" (a4)) →
    (a4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P f rt k_2 g1 a4 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hp_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_multiprocessing_util_py__close_stdin_wp.2.1) P (concreteOM P) f rt rt2 rt3 k_2 g1 a4
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_multiprocessing_util_py__exit_function_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_exiting" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt g1 h0 hc hip hst hown hrec hexc hlg_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_multiprocessing_util_py__exit_function_wp.2.1) P (concreteOM P) f rt rt2 rt4 g1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionContainer_format_option_help_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "option_list" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionContainer_format_option_help_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (res1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser__get_args_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg1)) ((k_2)) (res1)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (res1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt k_1 k_2 arg1 res1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser__get_args_wp.2.2.2) P (concreteOM P) f rt rt2 k_1 k_2 arg1 res1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_2)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_3 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser__process_args_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt k_2 k_3 arg2 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser__process_args_wp.2) P (concreteOM P) f rt rt2 k_2 k_3 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt16 : Rt) (rt18 : Rt) (rt26 : Rt) (rt28 : Rt) (rt33 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (m10 : Val) (m13 : Val) (call15 : Val) (call17 : Val) (m20 : Val) (m23 : Val) (call25 : Val) (call27 : Val) (m30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_format_help_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (2 < f.fast.size) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "usage" (a2)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a2) false) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "description" (a6)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a6) false) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m10)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "format_option_help" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [arg1])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [call15])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteMethodRead (rt18) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m20)) →
    (ConcreteMethodRead (rt18) (arg0) "format_epilog" (m23)) →
    (ConcreteExtCall ext (m23) ((withSelf (.null) [arg1])) ([]) (rt18) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall ext (m20) ((withSelf (.null) [call25])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteMethodRead (rt28) (.str "") "join" (m30)) →
    (ConcreteExtCall ext (m30) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 35) f none rt = .ok (call32) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt16 rt18 rt26 rt28 rt33 arg1 arg0 a2 a6 m10 m13 call15 call17 m20 m23 call25 call27 m30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hga_6 htr_7 hgm_8 hgm_9 hcall_0 hp_13 hcall_1 hp_17 hgm_18 hgm_19 hcall_2 hp_23 hcall_3 hp_27 hgm_28 hcall_4 hp_32
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt19 := rt18
  let rt22 := rt19
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_format_help_wp.2.2.2.2.2.2.2.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt16 rt18 rt19 rt22 rt26 rt28 rt29 rt33 arg1 arg0 a2 a6 m10 .null m13 .null call15 call17 m20 .null m23 .null call25 call27 m30 .null call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_23 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_32

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_get_default_values_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "process_default_values" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Values" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "defaults" (a8)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt10 arg0 a2 g5 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_get_default_values_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt7 rt10 arg0 a2 g5 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_print_usage_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "usage" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_print_usage_wp.2.2) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_print_version_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "version" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_OptionParser_print_version_wp.2.2) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_Values___eq___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Values" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "dict" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg1, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "NotImplemented" (g17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (g17) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 rt14 g1 arg1 g3 call5 g9 g11 call13 g17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14 hlg_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_optparse_py_Values___eq___wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 g1 arg1 g3 call5 g9 g11 call13 g17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_os_py__fspath_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g5)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (arg0) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt8 g1 arg0 g3 g5 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_os_py__fspath_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg0 g3 g5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt20 : Rt) (rt24 : Rt) (g1 : Val) (arg2 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (res13 : Val) (g17 : Val) (call19 : Val) (arg3 : Val) (arg4 : Val) (arg1 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_os_py__spawnvef_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g5)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg2, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteTruthy (rt8) (arg2) true) →
    (ConcreteBinOp (rt8) 26 ((arg2)) ((Val.int 0)) (res13)) →
    (ConcreteTruthy (rt8) (res13) true) →
    (ConcreteGlobalRead (rt8) f "fork" (g17)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [])) ([]) (rt8) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt20) (call19) false) →
    (arg3 = .none) →
    (ConcreteExtCall ext (arg4) ((withSelf (.null) [arg1, arg2])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 37) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt8 rt20 rt24 g1 arg2 g3 g5 call7 res13 g17 call19 arg3 arg4 arg1 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 htr_12 hbo_13 htr_14 hlg_15 hcall_1 hp_19 hp_20 htr_21 hp_22 hcall_2 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_os_py__spawnvef_wp.2.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 g1 arg2 g3 g5 call7 res13 g17 call19 arg3 arg4 arg1 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_21) hp_22 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_26

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ag.w17ag_Lib_pdb_py__pyrepl_available_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "getenv" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "PYTHON_BASIC_REPL"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.bool false) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt6 k_2 g1 a4 call5 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hcall_0 hp_5 htr_6 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17ag.w17ag_Lib_pdb_py__pyrepl_available_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 k_2 g1 a4 call5
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) hp_7

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__colorize_code_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "colorize" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (arg1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt k_1 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__colorize_code_wp.2.1) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__enable_multiline_input_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_GeneratorContextManager" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [dv5, arg0, arg1])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hp_11
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__enable_multiline_input_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt16 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__get_tb_and_exceptions_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "BaseException" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "tuple" (g9)) →
    (ConcreteGlobalRead (rt6) f "reversed" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([call15, arg1] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([call15, arg1] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt6 rt14 rt16 g1 arg1 g3 call5 g9 g11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hp_9 hlg_10 hlg_11 hcall_1 hp_15 hcall_2 hp_19
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__get_tb_and_exceptions_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 g1 arg1 g3 call5 g9 g11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__hold_exceptions_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_GeneratorContextManager" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [dv5, arg0, arg1])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hp_11
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__hold_exceptions_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__maybe_use_pyrepl_as_stdin_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_GeneratorContextManager" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [dv5, arg0, arg1])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hp_11
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__maybe_use_pyrepl_as_stdin_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt19 : Rt) (rt25 : Rt) (rt27 : Rt) (k_3 : Val) (arg1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (g12 : Val) (g14 : Val) (a17 : Val) (call18 : Val) (a21 : Val) (a23 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__print_invalid_arg_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "error" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.str "Argument is required for this command"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "inspect" (g8)) →
    (ConcreteAttrRead (rt7) (g8) "getdoc" (a11)) →
    (ConcreteGlobalRead (rt7) f "getattr" (g12)) →
    (ConcreteGlobalRead (rt7) f "sys" (g14)) →
    (ConcreteAttrRead (rt7) (g14) "_getframe" (a17)) →
    (ConcreteExtCall ext (a17) ((withSelf (.null) [Val.int 1])) ([]) (rt7) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead (rt19) (call18) "f_code" (a21)) →
    (ConcreteAttrRead (rt19) (a21) "co_name" (a23)) →
    (ConcreteExtCall ext (g12) ((withSelf (.null) [arg0, a23])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall ext (a11) ((withSelf (.null) [call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (2 < f.fast.size) →
    (call26 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 31) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt7 rt19 rt25 rt27 k_3 arg1 arg0 m4 call6 g8 a11 g12 g14 a17 call18 a21 a23 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hcall_0 hp_7 hlg_8 hga_9 hlg_10 hlg_11 hga_12 hcall_1 hp_16 hga_17 hga_18 hcall_2 hp_22 hcall_3 hp_26 hp_27 hp_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt13
  let rt16 := rt15
  let rt20 := rt19
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__print_invalid_arg_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt9 rt10 rt13 rt15 rt16 rt19 rt20 rt22 rt25 rt27 k_3 arg1 arg0 m4 .null call6 g8 a11 g12 g14 a17 call18 a21 a23 call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_26 hp_27 hp_28

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__show_display_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "displaying" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curframe" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt9) (call8) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7 hp_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb__show_display_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 rt11 arg0 a2 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_bp_commands_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .str "currentbp", .bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_bp_commands_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_break_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "breaks" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt arg1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hga_3 htr_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_break_wp.2.2.1) P (concreteOM P) f rt rt2 rt3 rt6 arg1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_disable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_print_invalid_arg" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt7 arg1 arg0 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_disable_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 arg1 arg0 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_display_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "displaying" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "message" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [.str "No expression is being displayed"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt11 arg1 arg0 a4 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hga_3 htr_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_display_wp.2.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt11 arg1 arg0 a4 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_enable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_print_invalid_arg" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt7 arg1 arg0 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_enable_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 arg1 arg0 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_exceptions_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_chained_exceptions" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "message" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str "Did not find chained exceptions. To move between exceptions, pdb/post_mortem must be given an exception object rather than a traceback."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt9 k_4 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_exceptions_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt9 k_4 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_longlist_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_print_invalid_arg" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt7 arg1 arg0 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_longlist_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 arg1 arg0 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_undisplay_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "displaying" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "pop" (m6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curframe" (a9)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [a9, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt11 arg1 arg0 a4 m6 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hga_3 hgm_4 hga_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_do_undisplay_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 rt11 arg1 arg0 a4 m6 .null a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_8 : Val) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_precmd_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "strip" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (arg1) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt5 k_8 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_precmd_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_8 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_rlcompleter_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .str "_rlcompleter"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteAttrRead (rt4) (arg0) "_rlcompleter" (a8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (a8) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt4 k_2 g1 arg0 call3 a8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6 hga_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_Pdb_rlcompleter_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 k_2 g1 arg0 call3 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt16 : Rt) (rt21 : Rt) (k_3 : Val) (k_4 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (arg0 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (a18 : Val) (arg1 : Val) (callkw20 : Val) (kw19 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_set_trace_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Pdb" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_last_pdb_instance" (a4)) →
    (a4 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Pdb" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "_last_pdb_instance" (a8)) →
    (2 < f.fast.size) →
    (arg0 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "set_trace" (a10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g11)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "_getframe" (a14)) →
    (ConcreteExtCall ext (a14) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrRead (rt16) (call15) "f_back" (a18)) →
    (kwNames (k_4) (rt16) = .ok kw19 (rt16)) →
    (ConcreteExtCall ext (a10) ((withSelf (.null) [a18, arg1])) (kw19) (rt16) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 26) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt16 rt21 k_3 k_4 g1 a4 g5 a8 arg0 a10 g11 a14 call15 a18 arg1 callkw20 kw19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hp_4 hlg_5 hga_6 hp_7 hp_8 hga_9 hlg_10 hga_11 hcall_0 hp_15 hga_16 hp_17 hcall_1 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave17ah.w17ah_Lib_pdb_py_set_trace_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt9 rt12 rt13 rt16 rt17 rt21 k_3 k_4 g1 a4 g5 a8 arg0 a10 g11 a14 call15 a18 arg1 callkw20 kw19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_21

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec)))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, b_57_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard31_bridge_count : Nat := 58
def shard31_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec))
theorem shard31_bridge_thm : shard31_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, chunk_2_thm⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-31"
    pyFile := "Lib/importlib/metadata/_adapters.py"
    pyFns := ["libBridgesExt_shard_31"]
    statement := "Concrete ObjModel bridges for 58 real Lib functions (17 pure concreteOM, 41 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt31.lean"
    status := .proven
    prop := ``shard31_bridge_spec
    thm := some ``shard31_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt31
