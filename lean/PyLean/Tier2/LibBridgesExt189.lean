import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22u
import PyLean.Bytecode.Wave22v
import PyLean.Bytecode.Wave22w

/-!
PyLean.Tier2.LibBridgesExt189 — Auto-generated ConcreteBridgeExt2 Shards (Shard 189, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt189

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (res3 : Val) (arg2 : Val) (res5 : Val) (res7 : Val) (res11 : Val) (res13 : Val) (res15 : Val) (res17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_adapt_L91_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 15 (arg0) (Val.int 2) (res3)) →
    (0 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (res3) (arg2) (res5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (res3) (res5) (res7)) →
    (0 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteCompare 148 (res7) (.int (455)) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (Val.int 36) (res7) (res11)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res7) (Val.int 38) (res13)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (res11) (res13) (res15)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (Val.int 0) (res15) (res17)) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 32) f none rt = .ok (res17) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt arg1 arg0 res3 arg2 res5 res7 res11 res13 res15 res17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hbo_4 hp_5 hbo_6 hbo_7 hp_8 hp_9 hcm_10 hbo_11 hbo_12 hbo_13 hbo_14 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_adapt_L91_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 arg1 arg0 res3 arg2 res5 res7 res11 res13 res15 res17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) hp_8 hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_14) hp_15

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val) (res1 : Val) (res3 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_decode_generalized_number_L127_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (arg1) (res1)) →
    (7 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (arg1) (Val.int 1) (res3)) →
    (1 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 65) (res1) (.bool false)) →
    (ConcreteCompare 58 (Val.int 48) (res1) (.bool false)) →
    (ConcreteCompare 88 (arg3) (.str "strict") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 41) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res3, .none] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res3, .none] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt arg0 arg1 res1 res3 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hbo_6 hp_7 hbo_8 hp_9 hcm_10 hcm_11 hcm_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_decode_generalized_number_L127_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 rt9 arg0 arg1 res1 res3 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_8) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_12)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt19 : Rt) (rt24 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (arg0 : Val) (m12 : Val) (g14 : Val) (res16 : Val) (call18 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_generate_generalized_integer_L78_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "T" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [Val.int 0, arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 18 (arg0) (call7) (.bool true)) →
    (ConcreteMethodRead (rt8) (call3) "append" (m12)) →
    (ConcreteGlobalRead (rt8) f "digits" (g14)) →
    (ConcreteBinOp2 (rt8) 26 (g14) (arg0) (res16)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [res16])) ([]) (rt8) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call3) "take_bytes" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt4 rt8 rt19 rt24 g1 call3 g5 arg1 call7 arg0 m12 g14 res16 call18 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hp_8 hlg_9 hcall_1 hp_13 hp_14 hcm_15 hgm_16 hlg_17 hbo_18 hcall_2 hp_22 hgm_23 hcall_3 hp_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt15 := rt11
  let rt17 := rt15
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_generate_generalized_integer_L78_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt20 rt24 g1 call3 g5 arg1 call7 arg0 m12 .null g14 res16 call18 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_insertion_sort_L158_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (Val.int 0) (call3) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 g1 arg1 call3 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hcall_0 hp_10 hcm_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_insertion_sort_L158_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg1 call3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt21 : Rt) (rt28 : Rt) (rt32 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (m18 : Val) (call20 : Val) (m25 : Val) (call27 : Val) (g29 : Val) (arg1 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_punycode_decode_L188_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "memoryview" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteMethodRead (rt14) (arg0) "rfind" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [.bytes [45]])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call20) (.int (-1)) (.bool true)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt21) (arg0) "upper" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt28) f "insertion_sort" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [.str "", call27, arg1])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt6 rt14 rt21 rt28 rt32 g1 arg0 g3 call5 g9 g11 call13 m18 call20 m25 call27 g29 arg1 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hgm_16 hcall_2 hp_20 hp_21 hcm_22 hp_23 hgm_24 hcall_3 hp_28 hp_29 hlg_30 hcall_4 hp_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt22 := rt21
  let rt24 := rt22
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_punycode_decode_L188_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt21 rt22 rt24 rt28 rt30 rt32 g1 arg0 g3 call5 g9 g11 call13 m18 .null call20 m25 .null call27 g29 arg1 call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (arg3 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_selective_find_L30_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 13 (arg3) (Val.int 1) (res5)) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (res5) (call3) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (k_1) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt4 k_1 g1 arg0 call3 arg3 res5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hbo_8 hp_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_punycode_py_selective_find_L30_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 k_1 g1 arg0 call3 arg3 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt16 : Rt) (rt21 : Rt) (rt25 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (m18 : Val) (call20 : Val) (g22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_quopri_codec_py_quopri_decode_L17_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "strict") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesIO" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "BytesIO" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "quopri" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "decode" (a14)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [call5, call9])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteMethodRead (rt16) (call9) "getvalue" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "len" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg0])) ([]) (rt21) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.ref (rt25).heap.size) { { rt25 with heap := (rt25).heap.push (.tuple ([call20, call24] : List Val).toArray) } with pyRecursionRemaining := ({ rt25 with heap := (rt25).heap.push (.tuple ([call20, call24] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt10 rt16 rt21 rt25 arg1 g3 arg0 call5 g7 call9 g11 a14 call15 m18 call20 g22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hcall_0 hp_7 hp_8 hlg_9 hcall_1 hp_13 hp_14 hlg_15 hga_16 hcall_2 hp_20 hgm_21 hcall_3 hp_25 hlg_26 hcall_4 hp_30
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt17 := rt16
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_quopri_codec_py_quopri_decode_L17_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt21 rt23 rt25 arg1 g3 arg0 call5 g7 call9 g11 a14 call15 m18 .null call20 g22 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt17 : Rt) (rt22 : Rt) (rt26 : Rt) (k_1 : Val) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (a14 : Val) (callkw16 : Val) (m19 : Val) (call21 : Val) (g23 : Val) (call25 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_quopri_codec_py_quopri_encode_L10_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "strict") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesIO" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "BytesIO" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "quopri" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "encode" (a14)) →
    (kwNames (k_1) (rt10) = .ok kw15 (rt10)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [call5, call9, .bool true])) (kw15) (rt10) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (call9) "getvalue" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "len" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg0])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.ref (rt26).heap.size) { { rt26 with heap := (rt26).heap.push (.tuple ([call21, call25] : List Val).toArray) } with pyRecursionRemaining := ({ rt26 with heap := (rt26).heap.push (.tuple ([call21, call25] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt6 rt10 rt17 rt22 rt26 k_1 arg1 g3 arg0 call5 g7 call9 g11 a14 callkw16 m19 call21 g23 call25 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hcall_0 hp_7 hp_8 hlg_9 hcall_1 hp_13 hp_14 hlg_15 hga_16 hp_17 hcall_2 hp_21 hgm_22 hcall_3 hp_26 hlg_27 hcall_4 hp_31
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt18 := rt17
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_quopri_codec_py_quopri_encode_L10_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 rt22 rt24 rt26 k_1 arg1 g3 arg0 call5 g7 call9 g11 a14 callkw16 m19 .null call21 g23 call25 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (arg1 : Val) (call8 : Val) (res10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_16_py_IncrementalDecoder_setstate_L89_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "BufferedIncrementalDecoder" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "setstate" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 26 (arg1) (Val.int 1) (res10)) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (res10) (Val.int 0) (.bool false)) →
    (ConcreteCompare 88 (res10) (Val.int 1) (.bool false)) →
    (ConcreteAttrWrite (rt9) (rt16) (arg0) "decoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt9 rt16 g1 a4 m6 arg0 arg1 call8 res10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 hbo_9 hp_10 hcm_11 hcm_12 hsa_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_16_py_IncrementalDecoder_setstate_L89_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt16 g1 a4 m6 .null arg0 arg1 call8 res10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_16_py_StreamReader_decode_L133_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "codecs" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_16_py_StreamReader_decode_L133_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (arg1 : Val) (call8 : Val) (res10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_32_py_IncrementalDecoder_setstate_L84_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "BufferedIncrementalDecoder" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "setstate" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 26 (arg1) (Val.int 1) (res10)) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (res10) (Val.int 0) (.bool false)) →
    (ConcreteCompare 88 (res10) (Val.int 1) (.bool false)) →
    (ConcreteAttrWrite (rt9) (rt16) (arg0) "decoder" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt9 rt16 g1 a4 m6 arg0 arg1 call8 res10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 hbo_9 hp_10 hcm_11 hcm_12 hsa_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_32_py_IncrementalDecoder_setstate_L84_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt16 g1 a4 m6 .null arg0 arg1 call8 res10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_32_py_StreamReader_decode_L128_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "codecs" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_32_py_StreamReader_decode_L128_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt19 : Rt) (rt25 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (res7 : Val) (g9 : Val) (a12 : Val) (g15 : Val) (a18 : Val) (arg0 : Val) (g20 : Val) (a23 : Val) (arg2 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_8_sig_py_StreamReader_decode_L105_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (call3) (Val.int 3) (.bool false)) →
    (ConcreteBinOp2 (rt4) 26 (arg1) (k_1) (res7)) →
    (ConcreteGlobalRead (rt4) f "codecs" (g9)) →
    (ConcreteAttrRead2 (rt4) (g9) "BOM_UTF8" (a12)) →
    (ConcreteCompare 88 (res7) (a12) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "codecs" (g15)) →
    (ConcreteAttrRead2 (rt4) (g15) "utf_8_decode" (a18)) →
    (ConcreteAttrWrite (rt4) (rt19) (arg0) "decode" (a18)) →
    (ConcreteGlobalRead (rt19) f "codecs" (g20)) →
    (ConcreteAttrRead2 (rt19) (g20) "utf_8_decode" (a23)) →
    (ConcreteExtCall2 ext (a23) ((withSelf (.null) [arg1, arg2])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt4 rt19 rt25 k_1 k_2 k_3 g1 arg1 call3 res7 g9 a12 g15 a18 arg0 g20 a23 arg2 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hcm_8 hbo_9 hlg_10 hga_11 hcm_12 hlg_13 hga_14 hsa_15 hlg_16 hga_17 hcall_1 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt17 := rt16
  let rt21 := rt19
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_8_sig_py_StreamReader_decode_L105_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 rt13 rt16 rt17 rt19 rt21 rt22 rt25 k_1 k_2 k_3 g1 arg1 call3 res7 g9 a12 g15 a18 arg0 g20 a23 arg2 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_8_sig_py_decode_L18_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg0) (k_1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hboe_2
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_utf_8_sig_py_decode_L18_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_2)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt19 : Rt) (rt24 : Rt) (rt33 : Rt) (rt35 : Rt) (rt37 : Rt) (rt41 : Rt) (rt46 : Rt) (rt50 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (a12 : Val) (a14 : Val) (arg2 : Val) (m16 : Val) (call18 : Val) (m21 : Val) (call23 : Val) (arg3 : Val) (res25 : Val) (res27 : Val) (m30 : Val) (call32 : Val) (call34 : Val) (call36 : Val) (call40 : Val) (m43 : Val) (call45 : Val) (g47 : Val) (call49 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_uu_codec_py_uu_encode_L16_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteCompare 88 (arg1) (.str "strict") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesIO" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "BytesIO" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (call5) "read" (a12)) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (call9) "write" (a14)) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg2) "replace" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.str "\n", .str "\\n"])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt19) (call18) "replace" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str "\r", .str "\\r"])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt24) 1 (arg3) (.int (511)) (res25)) →
    (ConcreteBinOp2 ({ rt24 with heap := (rt24).heap.push (.tuple ([res25, call23] : List Val).toArray) }) 6 (.str "begin %o %s\n") (.ref (rt24).heap.size) (res27)) →
    (ConcreteMethodRead ({ rt24 with heap := (rt24).heap.push (.tuple ([res25, call23] : List Val).toArray) }) (res27) "encode" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [.str "ascii"])) ([]) ({ rt24 with heap := (rt24).heap.push (.tuple ([res25, call23] : List Val).toArray) }) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [call32])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [Val.int 45])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteTruthy (rt37) (call36) false) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [.bytes [32, 10, 101, 110, 100, 10]])) ([]) (rt37) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteMethodRead (rt41) (call9) "getvalue" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [])) ([]) (rt41) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteGlobalRead (rt46) f "len" (g47)) →
    (ConcreteExtCall2 ext (g47) ((withSelf (.null) [arg0])) ([]) (rt46) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 66) f none rt = .ok (.ref (rt50).heap.size) { { rt50 with heap := (rt50).heap.push (.tuple ([call45, call49] : List Val).toArray) } with pyRecursionRemaining := ({ rt50 with heap := (rt50).heap.push (.tuple ([call45, call49] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 rt10 rt19 rt24 rt33 rt35 rt37 rt41 rt46 rt50 arg1 g3 arg0 call5 g7 call9 a12 a14 arg2 m16 call18 m21 call23 arg3 res25 res27 m30 call32 call34 call36 call40 m43 call45 g47 call49 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hlg_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15 hp_16 hga_17 hp_18 hga_19 hp_20 hgm_21 hcall_2 hp_25 hp_26 hgm_27 hcall_3 hp_31 hp_32 hbo_33 hbo_34 hgm_35 hcall_4 hp_39 hcall_5 hp_43 hcall_6 hp_47 hp_48 htr_49 hcall_7 hp_53 hgm_54 hcall_8 hp_58 hlg_59 hcall_9 hp_63
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt6
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt20 := rt19
  let rt26 := rt24
  let rt28 := { rt26 with heap := (rt26).heap.push (.tuple ([res25, call23] : List Val).toArray) }
  let rt29 := rt28
  let rt39 := rt37
  let rt42 := rt41
  let rt48 := rt46
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_uu_codec_py_uu_encode_L16_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt11 rt13 rt15 rt19 rt20 rt24 rt26 rt28 rt29 rt33 rt35 rt37 rt39 rt41 rt42 rt46 rt48 rt50 arg1 g3 arg0 call5 g7 call9 a12 a14 arg2 m16 .null call18 m21 .null call23 arg3 res25 res27 m30 .null call32 call34 call36 call40 m43 .null call45 g47 call49
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_47 hp_48 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_49) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_53 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_54) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_58 (concrete_loadGlobal_of_read _ _ _ _ hlg_59) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_63

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt9 : Rt) (rt10 : Rt) (arg1 : Val) (arg0 : Val) (g4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_IncrementalDecoder___init___L44_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "strict") (.bool true)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "errors" (arg1)) →
    (ConcreteGlobalRead (rt3) f "zlib" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "decompressobj" (a7)) →
    (ConcreteExtCall2 ext (a7) ((withSelf (.null) [])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "decompressobj" (call8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt3 rt9 rt10 arg1 arg0 g4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hsa_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_IncrementalDecoder___init___L44_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt9 rt10 arg1 arg0 g4 a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt9 : Rt) (rt10 : Rt) (arg1 : Val) (arg0 : Val) (g4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_IncrementalEncoder___init___L28_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "strict") (.bool true)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "errors" (arg1)) →
    (ConcreteGlobalRead (rt3) f "zlib" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "compressobj" (a7)) →
    (ConcreteExtCall2 ext (a7) ((withSelf (.null) [])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "compressobj" (call8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt3 rt9 rt10 arg1 arg0 g4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hsa_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_IncrementalEncoder___init___L28_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt9 rt10 arg1 arg0 g4 a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (arg1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (call7 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_zlib_decode_L17_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "strict") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "decompress" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.ref (rt12).heap.size) { { rt12 with heap := (rt12).heap.push (.tuple ([call7, call11] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([call7, call11] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt8 rt12 arg1 g3 a6 arg0 call7 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hga_4 hcall_0 hp_8 hlg_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_zlib_decode_L17_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt12 arg1 g3 a6 arg0 call7 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (arg1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (call7 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_zlib_encode_L13_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "strict") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "compress" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.ref (rt12).heap.size) { { rt12 with heap := (rt12).heap.push (.tuple ([call7, call11] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([call7, call11] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt8 rt12 arg1 g3 a6 arg0 call7 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hga_4 hcall_0 hp_8 hlg_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_encodings_zlib_codec_py_zlib_encode_L13_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt12 arg1 g3 a6 arg0 call7 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType___dir___L778_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "issubclass" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType___dir___L778_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_4 : Val) (k_22 : Val) (k_32 : Val) (k_33 : Val) (cf2 : Val) (arg5 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType___new___L481_code k_4 k_22 k_32 k_33)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[5]? = some arg5) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (34 < f.fast.size) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg5) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt4 k_4 k_22 k_32 k_33 cf2 arg5 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htre_4
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType___new___L481_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_4 k_22 k_32 k_33 cf2 arg5 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_4)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt14 : Rt) (rt16 : Rt) (k_1 : Val) (k_6 : Val) (mod1 : Val) (impv3 : Val) (impv5 : Val) (arg0 : Val) (a8 : Val) (a12 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType___signature___L1118_code k_1 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "inspect" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "Parameter" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteExtIsLazyImport ext (mod1) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod1) "Signature" (rt4) (rt6) (impv5)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "_member_names_" (a8)) →
    (ConcreteTruthy (rt6) (a8) true) →
    (ConcreteAttrRead2 (rt6) (impv3) "VAR_POSITIONAL" (a12)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [.str "values", a12])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.ref (rt14).heap.size])) ([]) ({ rt14 with heap := (rt14).heap.push (.list ([call13] : List Val).toArray) }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt2 rt4 rt6 rt14 rt16 k_1 k_6 mod1 impv3 impv5 arg0 a8 a12 call13 call15 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hlz_5 hif_6 hp_7 hga_8 htr_9 hga_10 hcall_0 hp_14 hcall_1 hp_18
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType___signature___L1118_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt11 rt14 rt16 k_1 k_6 mod1 impv3 impv5 arg0 a8 a12 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (concreteOMExt2_isLazyImport_of_ext P ext hlz_5) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType__convert__L909_code k_1 k_2 k_3 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 k_1 k_2 k_3 k_5 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType__convert__L909_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 k_3 k_5 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType__find_data_type__L999_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType__find_data_type__L999_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_2 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType__find_new__L1026_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "get" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "__new__", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt5) (.bool (((if pyIs (rt5) (arg3) (.none) then 1 else 0) ^^^ 1) != 0)) false) →
    (5 < f.fast.size) →
    ((call4 : Val) ≠ Val.none) →
    ((arg3 : Val) = Val.none) →
    (9 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.ref (rt5).heap.size) { { rt5 with heap := (rt5).heap.push (.tuple ([call4, .bool (((if pyIs (rt5) (arg3) (.none) then 1 else 0) ^^^ 1) != 0), .bool false] : List Val).toArray) } with pyRecursionRemaining := ({ rt5 with heap := (rt5).heap.push (.tuple ([call4, .bool (((if pyIs (rt5) (arg3) (.none) then 1 else 0) ^^^ 1) != 0), .bool false] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt5 k_2 arg1 m2 call4 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 htr_8 hp_9 hp_10 hp_11 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_EnumType__find_new__L1026_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 k_2 arg1 m2 .null call4 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 hp_10 hp_11 hp_12

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_Enum___dir___L1296_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_Enum___dir___L1296_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt10 : Rt) (arg0 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (arg1 : Val) (call9 : Val) (cv1 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py__is_private_L78_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteExtStr ext (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (.str cv1)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [.str (String.join (([Val.str "_", Val.str cv1, Val.str "__"] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "len" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 148 (call9) (call5) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.bool false) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt2 rt6 rt10 arg0 g3 call5 g7 arg1 call9 cv1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hst_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 hcm_15
  let rt4 := rt2
  let rt8 := rt6
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py__is_private_L78_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 arg0 g3 call5 g7 arg1 call9 cv1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py__old_convert__L2170_code k_1 k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 k_1 k_2 k_3 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py__old_convert__L2170_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 k_3 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt28 : Rt) (rt34 : Rt) (rt36 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (res11 : Val) (g15 : Val) (a18 : Val) (inv19 : Val) (res21 : Val) (res23 : Val) (res25 : Val) (call27 : Val) (res29 : Val) (res31 : Val) (arg1 : Val) (cv33 : String) (cv35 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_bin_L130_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__index__" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "bit_length" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteBinOp2 (rt10) 8 (Val.int 2) (call9) (res11)) →
    (2 < f.fast.size) →
    (ConcreteCompare 188 (call4) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt10) f "bltns" (g15)) →
    (ConcreteAttrRead2 (rt10) (g15) "bin" (a18)) →
    (ConcreteInv (call4) (inv19)) →
    (ConcreteBinOp2 (rt10) 10 (res11) (Val.int 1) (res21)) →
    (ConcreteBinOp2 (rt10) 0 (res21) (res11) (res23)) →
    (ConcreteBinOp2 (rt10) 12 (inv19) (res23) (res25)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [res25])) ([]) (rt10) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt28) 26 (call27) (k_3) (res29)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt28) 26 (call27) (k_4) (res31)) →
    (5 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    (ConcreteExtStr ext (res29) (rt28) (rt34) (.str cv33)) →
    (ConcreteExtStr ext (res31) (rt34) (rt36) (.str cv35)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.str (String.join (([Val.str cv33, Val.str " ", Val.str cv35] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt5 rt10 rt28 rt34 rt36 k_3 k_4 arg0 m2 call4 m7 call9 res11 g15 a18 inv19 res21 res23 res25 call27 res29 res31 arg1 cv33 cv35 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hbo_13 hp_14 hcm_15 hlg_16 hga_17 hiv_18 hbo_19 hbo_20 hbo_21 hcall_2 hp_25 hp_26 hbo_27 hp_28 hbo_29 hp_30 hp_31 hst_32 hst_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt22 := rt20
  let rt24 := rt22
  let rt26 := rt24
  let rt30 := rt28
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_bin_L130_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt13 rt16 rt17 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 k_3 k_4 arg0 m2 .null call4 m7 .null call9 res11 g15 a18 inv19 res21 res23 res25 call27 res29 res31 arg1 cv33 cv35
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_invert_of_inv P ext ctx _ _ _ hiv_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) hp_28 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 hp_31 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_32) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_33)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt19 : Rt) (rt21 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (res10 : Val) (a13 : Val) (a15 : Val) (a17 : Val) (a23 : Val) (cv18 : String) (cv20 : String) (cv24 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_global_flag_repr_L1708_code)) →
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
    (ConcreteAttrRead2 (rt9) (arg0) "__class__" (a13)) →
    (ConcreteAttrRead2 (rt9) (a13) "__name__" (a15)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "_name_" (a17)) →
    ((a17 : Val) = Val.none) →
    (ConcreteExtStr ext (res10) (rt9) (rt19) (.str cv18)) →
    (ConcreteExtStr ext (a15) (rt19) (rt21) (.str cv20)) →
    (ConcreteAttrRead2 (rt21) (arg0) "_value_" (a23)) →
    (ConcreteExtRepr ext (a23) (rt21) (rt25) (.str cv24)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.str (String.join (([Val.str cv18, Val.str ".", Val.str cv20, Val.str "(", Val.str cv24, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt9 rt19 rt21 rt25 arg0 a2 a4 m6 call8 res10 a13 a15 a17 a23 cv18 cv20 cv24 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hgm_3 hcall_0 hp_7 hbo_8 hp_9 hga_10 hga_11 hp_12 hga_13 hp_14 hst_15 hst_16 hga_17 hrp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_enum_py_global_flag_repr_L1708_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt11 rt12 rt14 rt16 rt19 rt21 rt22 rt25 arg0 a2 a4 m6 .null call8 res10 a13 a15 a17 a23 cv18 cv20 cv24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_15) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_18)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt21 : Rt) (rt24 : Rt) (rt26 : Rt) (rt31 : Rt) (rt36 : Rt) (rt40 : Rt) (rt42 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g15 : Val) (arg1 : Val) (call17 : Val) (sm19 : Val) (sself20 : Val) (sm22 : Val) (sself23 : Val) (call25 : Val) (m28 : Val) (call30 : Val) (m33 : Val) (call35 : Val) (call39 : Val) (call41 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_filecmp_py__do_cmp_L75_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BUFSIZE" (g1)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "open" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0, .str "rb"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "open" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg1, .str "rb"])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 1) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 0) (rt21) (rt24) (some (sm22, sself23))) →
    (ConcreteExtCall2 ext (sm22) ((withSelf (sself23) [])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt26) (call13) "read" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [g1])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt31) (call25) "read" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [g1])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteCompare 119 (call30) (call35) (.bool true)) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [.none, .none, .none])) ([]) (rt36) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt40) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 53) f none rt = .ok (.bool false) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt18 rt21 rt24 rt26 rt31 rt36 rt40 rt42 g1 g3 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 arg1 call17 sm19 sself20 sm22 sself23 call25 m28 call30 m33 call35 call39 call41 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hlg_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hp_15 hlg_16 hcall_2 hp_20 hls_21 hls_22 hcall_3 hp_26 hp_27 hgm_28 hcall_4 hp_32 hp_33 hgm_34 hcall_5 hp_38 hp_39 hcm_40 hcall_6 hp_44 hcall_7 hp_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt16 := rt14
  let rt27 := rt26
  let rt32 := rt31
  let rt37 := rt36
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_filecmp_py__do_cmp_L75_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt18 rt21 rt24 rt26 rt27 rt31 rt32 rt36 rt37 rt40 rt42 g1 g3 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 arg1 call17 sm19 sself20 sm22 sself23 call25 m28 .null call30 m33 .null call35 call39 call41
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_21) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 hp_39 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_40) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_48

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt18 : Rt) (rt20 : Rt) (g1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (call7 : Val) (call9 : Val) (g11 : Val) (g13 : Val) (a16 : Val) (arg1 : Val) (call17 : Val) (call19 : Val) (res21 : Val) (g23 : Val) (a26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_filecmp_py_cmp_L30_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_sig" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "stat" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_sig" (g11)) →
    (ConcreteGlobalRead (rt10) f "os" (g13)) →
    (ConcreteAttrRead2 (rt10) (g13) "stat" (a16)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [arg1])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt20) 26 (call9) (Val.int 0) (res21)) →
    (ConcreteGlobalRead (rt20) f "stat" (g23)) →
    (ConcreteAttrRead2 (rt20) (g23) "S_IFREG" (a26)) →
    (ConcreteCompare 119 (res21) (a26) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.bool false) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt8 rt10 rt18 rt20 g1 g3 a6 arg0 call7 call9 g11 g13 a16 arg1 call17 call19 res21 g23 a26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hga_4 hcall_0 hp_8 hcall_1 hp_12 hp_13 hlg_14 hlg_15 hga_16 hcall_2 hp_20 hcall_3 hp_24 hp_25 hbo_26 hlg_27 hga_28 hcm_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_filecmp_py_cmp_L30_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt25 rt27 g1 g3 a6 arg0 call7 call9 g11 g13 a16 arg1 call17 call19 res21 g23 a26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22u.w22u_Lib_filecmp_py_dircmp_phase2_L155_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "common_dirs" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave22u.w22u_Lib_filecmp_py_dircmp_phase2_L155_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (arg3 : Val) (arg4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (ev1 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py__cmp_L292_code)) →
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
    (ConcreteExtCall2Err ext (arg4) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2))) f "OSError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2))) f "ValueError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2))).heap.size) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (Val.int 2) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt2 rt7 rt9 arg3 arg4 arg0 arg1 arg2 ev1 g3 g5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hcall_0 hlg_8 hlg_9 hp_10 hp_11
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 9 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py__cmp_L292_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 arg3 arg4 arg0 arg1 arg2 ev1 g3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concreteExtCall2Err_methodParts hcall_0 _) (concreteExtCall2Err_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_err P ext ctx hcall_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 hp_11

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py_demo_L307_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "sys" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt2 k_1 k_4 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py_demo_L307_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py_dircmp_phase3_L192_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "cmpfiles" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py_dircmp_phase3_L192_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (call7 : Val) (a10 : Val) (a14 : Val) (a18 : Val) (a22 : Val) (a26 : Val) (a30 : Val) (a34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py_dircmp_report_L213_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "print" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "left" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "right" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str "diff", a4, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg0) "left_only" (a10)) →
    (ConcreteTruthy (rt8) (a10) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "right_only" (a14)) →
    (ConcreteTruthy (rt8) (a14) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "same_files" (a18)) →
    (ConcreteTruthy (rt8) (a18) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "diff_files" (a22)) →
    (ConcreteTruthy (rt8) (a22) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "funny_files" (a26)) →
    (ConcreteTruthy (rt8) (a26) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "common_dirs" (a30)) →
    (ConcreteTruthy (rt8) (a30) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "common_funny" (a34)) →
    (ConcreteTruthy (rt8) (a34) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt8 g1 arg0 a4 a6 call7 a10 a14 a18 a22 a26 a30 a34 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hcall_0 hp_7 hga_8 htr_9 hga_10 htr_11 hga_12 htr_13 hga_14 htr_15 hga_16 htr_17 hga_18 htr_19 hga_20 htr_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt24 := rt21
  let rt25 := rt24
  let rt28 := rt25
  let rt29 := rt28
  let rt32 := rt29
  let rt33 := rt32
  let rt36 := rt33
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_filecmp_py_dircmp_report_L213_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt28 rt29 rt32 rt33 rt36 g1 arg0 a4 a6 call7 a10 a14 a18 a22 a26 a30 a34
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (rt21 : Rt) (rt32 : Rt) (rt37 : Rt) (rt38 : Rt) (rt41 : Rt) (k_1 : Val) (k_9 : Val) (k_10 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg6 : Val) (arg7 : Val) (g22 : Val) (a25 : Val) (a27 : Val) (arg4 : Val) (m34 : Val) (call36 : Val) (arg5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py_FileInput___init___L184_code k_1 k_9 k_10)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1] : List Val).toArray) }) (rt9) (arg0) "_files" (.ref (rt6).heap.size)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_inplace" (arg2)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_backup" (arg3)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_savestdout" (.none)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_output" (.none)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_filename" (.none)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_startlineno" (Val.int 0)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_filelineno" (Val.int 0)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_file" (.none)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_isstdin" (.bool false)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_backupfilename" (.none)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "_encoding" (arg6)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "_errors" (arg7)) →
    (ConcreteGlobalRead (rt21) f "sys" (g22)) →
    (ConcreteAttrRead2 (rt21) (g22) "flags" (a25)) →
    (ConcreteAttrRead2 (rt21) (a25) "warn_default_encoding" (a27)) →
    (ConcreteTruthy (rt21) (a27) false) →
    (ConcreteContains (rt21) (k_10) (arg4) true) →
    (ConcreteAttrWrite (rt21) (rt32) (arg0) "_mode" (arg4)) →
    (ConcreteMethodRead (rt32) (arg4) "replace" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [.str "r", .str "w"])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteAttrWrite (rt37) (rt38) (arg0) "_write_mode" (call36)) →
    (ConcreteTruthy (rt38) (arg5) false) →
    (ConcreteAttrWrite (rt38) (rt41) (arg0) "_openhook" (arg5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 71) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt6 rt9 rt10 rt11 rt12 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt32 rt37 rt38 rt41 k_1 k_9 k_10 g1 arg1 g3 call5 arg0 arg2 arg3 arg6 arg7 g22 a25 a27 arg4 m34 call36 arg5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hlg_9 hcall_0 hp_13 htr_14 hp_15 hsa_16 hsa_17 hsa_18 hsa_19 hsa_20 hsa_21 hsa_22 hsa_23 hsa_24 hsa_25 hsa_26 hsa_27 hsa_28 hlg_29 hga_30 hga_31 htr_32 hct_33 hsa_34 hgm_35 hcall_1 hp_39 hsa_40 htr_41 hsa_42
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt23 := rt21
  let rt24 := rt23
  let rt26 := rt24
  let rt29 := rt26
  let rt31 := rt29
  let rt33 := rt32
  let rt40 := rt38
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py_FileInput___init___L184_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt10 rt11 rt12 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt23 rt24 rt26 rt29 rt31 rt32 rt33 rt37 rt38 rt40 rt41 k_1 k_9 k_10 g1 arg1 g3 call5 arg0 arg2 arg3 arg6 arg7 g22 a25 a27 arg4 m34 .null call36 arg5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_39 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_41) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_42)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt8 : Rt) (rt13 : Rt) (rt14 : Rt) (rt19 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (a7 : Val) (a12 : Val) (a18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py_FileInput_nextfile_L260_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_savestdout" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_savestdout" (.none)) →
    (ConcreteTruthy (rt3) (a2) false) →
    (ConcreteAttrRead2 (rt3) (arg0) "_output" (a7)) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite (rt3) (rt8) (arg0) "_output" (.none)) →
    (ConcreteTruthy (rt8) (a7) false) →
    (ConcreteAttrRead2 (rt8) (arg0) "_file" (a12)) →
    (3 < f.fast.size) →
    (ConcreteAttrWrite (rt8) (rt13) (arg0) "_file" (.none)) →
    (ConcreteExtDelAttr ext (arg0) "_readline" (rt13) (rt14)) →
    (ConcreteTruthy (rt14) (a12) false) →
    (ConcreteAttrRead2 (rt14) (arg0) "_backupfilename" (a18)) →
    (4 < f.fast.size) →
    (ConcreteAttrWrite (rt14) (rt19) (arg0) "_backupfilename" (.none)) →
    (ConcreteTruthy (rt19) (a18) false) →
    (ConcreteAttrWrite (rt19) (rt22) (arg0) "_isstdin" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt3 rt8 rt13 rt14 rt19 rt22 arg0 a2 a7 a12 a18 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hsa_3 htr_4 hga_5 hp_6 hsa_7 htr_8 hga_9 hp_10 hsa_11 hda_12 htr_13 hga_14 hp_15 hsa_16 htr_17 hsa_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt6 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py_FileInput_nextfile_L260_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt10 rt11 rt13 rt14 rt16 rt17 rt19 rt21 rt22 arg0 a2 a7 a12 a18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py__test_L426_code k_1 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "getopt" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt2 k_1 k_5 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py__test_L426_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_5 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt20 : Rt) (k_5 : Val) (arg2 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (res10 : Val) (g16 : Val) (arg1 : Val) (arg3 : Val) (callkw19 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py_hook_compressed_L401_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "splitext" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 26 (call8) (Val.int 1) (res10)) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (res10) (.str ".gz") (.bool false)) →
    (ConcreteCompare 88 (res10) (.str ".bz2") (.bool false)) →
    (ConcreteGlobalRead (rt9) f "open" (g16)) →
    (kwNames (k_5) (rt9) = .ok kw18 (rt9)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg0, arg1, arg2, arg3])) (kw18) (rt9) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (callkw19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt9 rt20 k_5 arg2 g1 a4 m6 arg0 call8 res10 g16 arg1 arg3 callkw19 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hgm_7 hcall_0 hp_11 hbo_12 hp_13 hcm_14 hcm_15 hlg_16 hp_17 hcall_1 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fileinput_py_hook_compressed_L401_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt17 rt20 k_5 arg2 g1 a4 m6 .null arg0 call8 res10 g16 arg1 arg3 callkw19 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) hp_17 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt18 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (a16 : Val) (call17 : Val) (a20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fnmatch_py__compile_pattern_L43_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "translate" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "re" (g13)) →
    (ConcreteAttrRead2 (rt12) (g13) "compile" (a16)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [call11])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrRead2 (rt18) (call17) "match" (a20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (a20) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt6 rt12 rt18 g1 arg0 g3 call5 g9 call11 g13 a16 call17 a20 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hcall_1 hp_12 hp_13 hlg_14 hga_15 hcall_2 hp_19 hga_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fnmatch_py__compile_pattern_L43_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 g1 arg0 g3 call5 g9 call11 g13 a16 call17 a20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fnmatch_py_filter_L53_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fnmatch_py_filter_L53_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fnmatch_py_filterfalse_L70_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fnmatch_py_filterfalse_L70_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fractions_py_Fraction___copy___L1070_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "Fraction" (g5)) →
    (ConcreteCompare 88 (call3) (g5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fractions_py_Fraction___copy___L1070_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 g1 arg0 call3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_fractions_py_Fraction___deepcopy___L1075_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "Fraction" (g5)) →
    (ConcreteCompare 88 (call3) (g5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_fractions_py_Fraction___deepcopy___L1075_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 g1 arg0 call3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (arg5 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_TLS___init___L711_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[5]? = some arg5) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (9 < f.fast.size) →
    ((arg5 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "ssl" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt4 k_1 cf2 arg5 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlge_5
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_TLS___init___L711_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 arg5 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_5)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt27 : Rt) (rt39 : Rt) (rt40 : Rt) (rt50 : Rt) (rt51 : Rt) (k_4 : Val) (k_6 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (a14 : Val) (a16 : Val) (g17 : Val) (a20 : Val) (m24 : Val) (call26 : Val) (a29 : Val) (m31 : Val) (a34 : Val) (a36 : Val) (callkw38 : Val) (a42 : Val) (m44 : Val) (a47 : Val) (callkw49 : Val) (kw37 : List String) (kw48 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_TLS_auth_L726_code k_4 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sock" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ssl" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "SSLSocket" (a8)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "context" (a14)) →
    (ConcreteAttrRead2 (rt10) (a14) "protocol" (a16)) →
    (ConcreteGlobalRead (rt10) f "ssl" (g17)) →
    (ConcreteAttrRead2 (rt10) (g17) "PROTOCOL_TLS" (a20)) →
    (ConcreteCompare 188 (a16) (a20) (.bool false)) →
    (ConcreteMethodRead (rt10) (arg0) "voidcmd" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "AUTH SSL"])) ([]) (rt10) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt27) (arg0) "context" (a29)) →
    (ConcreteMethodRead (rt27) (a29) "wrap_socket" (m31)) →
    (ConcreteAttrRead2 (rt27) (arg0) "sock" (a34)) →
    (ConcreteAttrRead2 (rt27) (arg0) "host" (a36)) →
    (kwNames (k_4) (rt27) = .ok kw37 (rt27)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [a34, a36])) (kw37) (rt27) (rt39) (callkw38)) →
    (rt39.pendingExc = .null) →
    (ConcreteAttrWrite (rt39) (rt40) (arg0) "sock" (callkw38)) →
    (ConcreteAttrRead2 (rt40) (arg0) "sock" (a42)) →
    (ConcreteMethodRead (rt40) (a42) "makefile" (m44)) →
    (ConcreteAttrRead2 (rt40) (arg0) "encoding" (a47)) →
    (kwNames (k_6) (rt40) = .ok kw48 (rt40)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [.str "r", a47])) (kw48) (rt40) (rt50) (callkw49)) →
    (rt50.pendingExc = .null) →
    (ConcreteAttrWrite (rt50) (rt51) (arg0) "file" (callkw49)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (call26) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt10 rt27 rt39 rt40 rt50 rt51 k_4 k_6 g1 arg0 a4 g5 a8 call9 a14 a16 g17 a20 m24 call26 a29 m31 a34 a36 callkw38 a42 m44 a47 callkw49 kw37 kw48 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hga_4 hcall_0 hp_8 htr_9 hga_10 hga_11 hlg_12 hga_13 hcm_14 hgm_15 hcall_1 hp_19 hp_20 hga_21 hgm_22 hga_23 hga_24 hp_25 hcall_2 hp_29 hsa_30 hga_31 hgm_32 hga_33 hp_34 hcall_3 hp_38 hsa_39
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt19 := rt18
  let rt21 := rt19
  let rt23 := rt21
  let rt28 := rt27
  let rt30 := rt28
  let rt33 := rt30
  let rt35 := rt33
  let rt41 := rt40
  let rt43 := rt41
  let rt46 := rt43
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_TLS_auth_L726_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt23 rt27 rt28 rt30 rt33 rt35 rt39 rt40 rt41 rt43 rt46 rt50 rt51 k_4 k_6 g1 arg0 a4 g5 a8 call9 a14 a16 g17 a20 m24 .null call26 a29 m31 .null a34 a36 callkw38 a42 m44 .null a47 callkw49 kw37 kw48
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) hp_34 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_TLS_ntransfercmd_L770_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt4 k_0 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_TLS_ntransfercmd_L770_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt22 : Rt) (k_3 : Val) (k_4 : Val) (g1 : Val) (res3 : Val) (arg0 : Val) (a6 : Val) (a10 : Val) (m12 : Val) (g14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_abort_L264_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "B_CRLF" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.bytes [65, 66, 79, 82]) (g1) (res3)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debugging" (a6)) →
    (ConcreteCompare 148 (a6) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sock" (a10)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "sendall" (m12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MSG_OOB" (g14)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [res3, g14])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (arg0) "getmultiline" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt22) 26 (call21) (k_3) (res23)) →
    (ConcreteContains (rt22) (k_4) (res23) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt17 rt22 k_3 k_4 g1 res3 arg0 a6 a10 m12 g14 call16 m19 call21 res23 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hp_3 hga_4 hcm_5 hga_6 hgm_7 hlg_8 hcall_0 hp_12 hgm_13 hcall_1 hp_17 hp_18 hbo_19 hct_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt15 := rt11
  let rt18 := rt17
  let rt24 := rt22
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_abort_L264_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt11 rt15 rt17 rt18 rt22 rt24 rt26 k_3 k_4 g1 res3 arg0 a6 a10 m12 .null g14 call16 m19 .null call21 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_20)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt18 : Rt) (rt33 : Rt) (rt34 : Rt) (rt39 : Rt) (rt49 : Rt) (rt50 : Rt) (rt55 : Rt) (rt56 : Rt) (k_3 : Val) (k_5 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg0 : Val) (a8 : Val) (arg4 : Val) (g9 : Val) (a12 : Val) (a14 : Val) (a16 : Val) (call17 : Val) (g19 : Val) (a22 : Val) (a24 : Val) (a26 : Val) (a28 : Val) (a30 : Val) (callkw32 : Val) (a36 : Val) (a38 : Val) (a41 : Val) (m43 : Val) (a46 : Val) (callkw48 : Val) (m52 : Val) (call54 : Val) (a58 : Val) (kw31 : List String) (kw47 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_connect_L139_code k_3 k_5)) →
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
    (ConcreteCompare 119 (arg1) (.str "") (.bool false)) →
    (ConcreteCompare 148 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteCompare 119 (arg3) (.int (-999)) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "timeout" (a8)) →
    ((a8 : Val) = Val.none) →
    ((arg4 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "audit" (a12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "host" (a14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "port" (a16)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [.str "ftplib.connect", arg0, a14, a16])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "socket" (g19)) →
    (ConcreteAttrRead2 (rt18) (g19) "create_connection" (a22)) →
    (ConcreteAttrRead2 (rt18) (arg0) "host" (a24)) →
    (ConcreteAttrRead2 (rt18) (arg0) "port" (a26)) →
    (ConcreteAttrRead2 ({ rt18 with heap := (rt18).heap.push (.tuple ([a24, a26] : List Val).toArray) }) (arg0) "timeout" (a28)) →
    (ConcreteAttrRead2 ({ rt18 with heap := (rt18).heap.push (.tuple ([a24, a26] : List Val).toArray) }) (arg0) "source_address" (a30)) →
    (kwNames (k_3) ({ rt18 with heap := (rt18).heap.push (.tuple ([a24, a26] : List Val).toArray) }) = .ok kw31 ({ rt18 with heap := (rt18).heap.push (.tuple ([a24, a26] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (a22) ((withSelf (.null) [.ref (rt18).heap.size, a28, a30])) (kw31) ({ rt18 with heap := (rt18).heap.push (.tuple ([a24, a26] : List Val).toArray) }) (rt33) (callkw32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "sock" (callkw32)) →
    (ConcreteAttrRead2 (rt34) (arg0) "sock" (a36)) →
    (ConcreteAttrRead2 (rt34) (a36) "family" (a38)) →
    (ConcreteAttrWrite (rt34) (rt39) (arg0) "af" (a38)) →
    (ConcreteAttrRead2 (rt39) (arg0) "sock" (a41)) →
    (ConcreteMethodRead (rt39) (a41) "makefile" (m43)) →
    (ConcreteAttrRead2 (rt39) (arg0) "encoding" (a46)) →
    (kwNames (k_5) (rt39) = .ok kw47 (rt39)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [.str "r", a46])) (kw47) (rt39) (rt49) (callkw48)) →
    (rt49.pendingExc = .null) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "file" (callkw48)) →
    (ConcreteMethodRead (rt50) (arg0) "getresp" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [])) ([]) (rt50) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteAttrWrite (rt55) (rt56) (arg0) "welcome" (call54)) →
    (ConcreteAttrRead2 (rt56) (arg0) "welcome" (a58)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 68) f none rt = .ok (a58) { rt56 with pyRecursionRemaining := (rt56).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt18 rt33 rt34 rt39 rt49 rt50 rt55 rt56 k_3 k_5 arg1 arg2 arg3 arg0 a8 arg4 g9 a12 a14 a16 call17 g19 a22 a24 a26 a28 a30 callkw32 a36 a38 a41 m43 a46 callkw48 m52 call54 a58 kw31 kw47 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hcm_5 hcm_6 hcm_7 hga_8 hp_9 hp_10 hlg_11 hga_12 hga_13 hga_14 hcall_0 hp_18 hlg_19 hga_20 hga_21 hga_22 hga_23 hga_24 hp_25 hcall_1 hp_29 hsa_30 hga_31 hga_32 hsa_33 hga_34 hgm_35 hga_36 hp_37 hcall_2 hp_41 hsa_42 hgm_43 hcall_3 hp_47 hsa_48 hga_49
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt20 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := { rt25 with heap := (rt25).heap.push (.tuple ([a24, a26] : List Val).toArray) }
  let rt29 := rt27
  let rt35 := rt34
  let rt37 := rt35
  let rt40 := rt39
  let rt42 := rt40
  let rt45 := rt42
  let rt51 := rt50
  let rt57 := rt56
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_connect_L139_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt13 rt15 rt18 rt20 rt21 rt23 rt25 rt27 rt29 rt33 rt34 rt35 rt37 rt39 rt40 rt42 rt45 rt49 rt50 rt51 rt55 rt56 rt57 k_3 k_5 arg1 arg2 arg3 arg0 a8 arg4 g9 a12 a14 a16 call17 g19 a22 a24 a26 a28 a30 callkw32 a36 a38 a41 m43 .null a46 callkw48 m52 .null call54 a58 kw31 kw47
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) hp_37 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_41 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_42) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_47 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (k_3 : Val) (arg1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_cwd_L608_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "..") (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "voidcmd" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "CDUP"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt7 k_3 arg1 arg0 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_cwd_L608_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 k_3 arg1 arg0 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_dir_L550_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGetItemErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (.int (-1)) (.none) .none) }) (rt2) (arg1) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgie_3
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_dir_L550_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getItem_of_err P HostExt2.empty ctx _ _ _ _ _ hgie_3)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (res8 : Val) (call10 : Val) (g12 : Val) (call14 : Val) (a17 : Val) (a21 : Val) (sl26 : Val) (g28 : Val) (sl32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_getline_L211_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "readline" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "maxline" (a7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a7) (Val.int 1) (res8)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [res8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "len" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call10])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "maxline" (a17)) →
    (ConcreteCompare 148 (call14) (a17) (.bool false)) →
    (ConcreteAttrRead2 (rt15) (arg0) "debugging" (a21)) →
    (ConcreteCompare 148 (a21) (Val.int 1) (.bool false)) →
    (ConcreteTruthy (rt15) (call10) true) →
    (ConcreteGetItem ({ rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) }) (call10) (.ref (rt15).heap.size) (sl26)) →
    (ConcreteGlobalRead ({ rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) }) f "CRLF" (g28)) →
    (ConcreteCompare 88 (sl26) (g28) (.bool true)) →
    (ConcreteGetItem ({ { rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) }) (call10) (.ref ({ rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) }).heap.size) (sl32)) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (sl32) { { { rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) } with pyRecursionRemaining := ({ { rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt15 with heap := (rt15).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt11 rt15 arg0 a2 m4 a7 res8 call10 g12 call14 a17 a21 sl26 g28 sl32 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hbo_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 hga_15 hcm_16 hga_17 hcm_18 htr_19 hgi_20 hlg_21 hcm_22 hgi_23 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := rt6
  let rt13 := rt11
  let rt16 := rt15
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt25 := rt22
  let rt27 := { rt25 with heap := (rt25).heap.push (.slice (.int (-2)) (.none) .none) }
  let rt29 := rt27
  let rt30 := rt29
  let rt33 := { rt30 with heap := (rt30).heap.push (.slice (.none) (.int (-2)) .none) }
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_getline_L211_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt11 rt13 rt15 rt16 rt18 rt20 rt22 rt25 rt27 rt29 rt30 rt33 arg0 a2 m4 .null a7 res8 call10 g12 call14 a17 a21 sl26 g28 sl32
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_23) hp_24

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_0 : Val) (k_2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (res6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_getmultiline_L229_code k_0 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt5) 26 (call4) (k_0) (res6)) →
    (ConcreteCompare 88 (res6) (.str "-") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt5 k_0 k_2 arg0 m2 call4 res6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hbo_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_getmultiline_L229_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 k_0 k_2 arg0 m2 .null call4 res6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (k_8 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg0 : Val) (m10 : Val) (res12 : Val) (call14 : Val) (res16 : Val) (res20 : Val) (res24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_login_L395_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) true) →
    (ConcreteCompare 88 (arg1) (.str "anonymous") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sendcmd" (m10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "USER ") (arg1) (res12)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [res12])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt15) 26 (call14) (Val.int 0) (res16)) →
    (ConcreteCompare 88 (res16) (.str "3") (.bool false)) →
    (ConcreteBinOp2 (rt15) 26 (call14) (Val.int 0) (res20)) →
    (ConcreteCompare 88 (res20) (.str "3") (.bool false)) →
    (ConcreteBinOp2 (rt15) 26 (call14) (Val.int 0) (res24)) →
    (ConcreteCompare 119 (res24) (.str "2") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt15 k_8 arg1 arg2 arg3 arg0 m10 res12 call14 res16 res20 res24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 htr_5 htr_6 hcm_7 hgm_8 hbo_9 hcall_0 hp_13 hp_14 hbo_15 hcm_16 hbo_17 hcm_18 hbo_19 hcm_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt9
  let rt17 := rt15
  let rt18 := rt17
  let rt21 := rt18
  let rt22 := rt21
  let rt25 := rt22
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_login_L395_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt13 rt15 rt17 rt18 rt21 rt22 rt25 rt26 k_8 arg1 arg2 arg3 arg0 m10 .null res12 call14 res16 res20 res24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_makepasv_L324_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "af" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_makepasv_L324_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (rt23 : Rt) (rt38 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (callkw8 : Val) (m11 : Val) (call13 : Val) (res15 : Val) (a18 : Val) (m20 : Val) (call22 : Val) (res24 : Val) (a27 : Val) (g28 : Val) (a31 : Val) (m35 : Val) (call37 : Val) (a40 : Val) (g41 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_makeport_L311_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "create_server" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "af" (a6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [k_2, a6, Val.int 1])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt9) (callkw8) "getsockname" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteBinOp2 (rt14) 26 (call13) (Val.int 1) (res15)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "sock" (a18)) →
    (ConcreteMethodRead (rt14) (a18) "getsockname" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteBinOp2 (rt23) 26 (call22) (Val.int 0) (res24)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt23) (arg0) "af" (a27)) →
    (ConcreteGlobalRead (rt23) f "socket" (g28)) →
    (ConcreteAttrRead2 (rt23) (g28) "AF_INET" (a31)) →
    (ConcreteCompare 88 (a27) (a31) (.bool false)) →
    (ConcreteMethodRead (rt23) (arg0) "sendeprt" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [res24, res15])) ([]) (rt23) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrRead2 (rt38) (arg0) "timeout" (a40)) →
    (ConcreteGlobalRead (rt38) f "_GLOBAL_DEFAULT_TIMEOUT" (g41)) →
    (((((if pyIs (rt38) (a40) (g41) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (callkw8) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt9 rt14 rt23 rt38 k_1 k_2 g1 a4 arg0 a6 callkw8 m11 call13 res15 a18 m20 call22 res24 a27 g28 a31 m35 call37 a40 g41 kw7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hp_4 hcall_0 hp_8 hp_9 hgm_10 hcall_1 hp_14 hbo_15 hp_16 hga_17 hgm_18 hcall_2 hp_22 hbo_23 hp_24 hga_25 hlg_26 hga_27 hcm_28 hgm_29 hcall_3 hp_33 hga_34 hlg_35 hp_36
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt25 := rt23
  let rt26 := rt25
  let rt29 := rt26
  let rt30 := rt29
  let rt32 := rt30
  let rt34 := rt32
  let rt39 := rt38
  let rt42 := rt39
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_makeport_L311_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 rt14 rt16 rt17 rt19 rt23 rt25 rt26 rt29 rt30 rt32 rt34 rt38 rt39 rt42 k_1 k_2 g1 a4 arg0 a6 callkw8 m11 .null call13 res15 a18 m20 .null call22 res24 a27 g28 a31 m35 .null call37 a40 g41 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) hp_36

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_5 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_ntransfercmd_L336_code k_1 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (3 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "passiveserver" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 k_1 k_5 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_ntransfercmd_L336_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_5 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt30 : Rt) (rt32 : Rt) (arg1 : Val) (g5 : Val) (a8 : Val) (arg0 : Val) (call9 : Val) (g11 : Val) (res13 : Val) (a16 : Val) (a20 : Val) (m22 : Val) (m25 : Val) (a28 : Val) (call29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_putline_L195_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "\r") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "\n") false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "audit" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [.str "ftplib.sendcmd", arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "CRLF" (g11)) →
    (ConcreteBinOp2 (rt10) 0 (arg1) (g11) (res13)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (arg0) "debugging" (a16)) →
    (ConcreteCompare 148 (a16) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt10) (arg0) "sock" (a20)) →
    (ConcreteMethodRead (rt10) (a20) "sendall" (m22)) →
    (ConcreteMethodRead (rt10) (res13) "encode" (m25)) →
    (ConcreteAttrRead2 (rt10) (arg0) "encoding" (a28)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [a28])) ([]) (rt10) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [call29])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt10 rt30 rt32 arg1 g5 a8 arg0 call9 g11 res13 a16 a20 m22 m25 a28 call29 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hct_3 hlg_4 hga_5 hcall_0 hp_9 hlg_10 hbo_11 hp_12 hga_13 hcm_14 hga_15 hgm_16 hgm_17 hga_18 hcall_1 hp_22 hcall_2 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt24 := rt21
  let rt27 := rt24
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_putline_L195_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 rt14 rt15 rt17 rt19 rt21 rt24 rt27 rt30 rt32 arg1 g5 a8 arg0 call9 g11 res13 a16 a20 m22 .null m25 .null a28 call29 call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (res4 : Val) (call6 : Val) (res8 : Val) (m13 : Val) (arg2 : Val) (res15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_rename_L593_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sendcmd" (m2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "RNFR ") (arg1) (res4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt7) 26 (call6) (Val.int 0) (res8)) →
    (ConcreteCompare 119 (res8) (.str "3") (.bool false)) →
    (ConcreteMethodRead (rt7) (arg0) "voidcmd" (m13)) →
    (ConcreteBinOp2 (rt7) 0 (.str "RNTO ") (arg2) (res15)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [res15])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt7 rt18 arg0 m2 arg1 res4 call6 res8 m13 arg2 res15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hbo_4 hcall_0 hp_8 hp_9 hbo_10 hcm_11 hgm_12 hbo_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt16 := rt12
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_rename_L593_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt16 rt18 arg0 m2 .null arg1 res4 call6 res8 m13 .null arg2 res15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt26 : Rt) (rt29 : Rt) (rt32 : Rt) (rt34 : Rt) (rt43 : Rt) (rt47 : Rt) (rt61 : Rt) (rt63 : Rt) (rt68 : Rt) (k_3 : Val) (arg2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (m20 : Val) (a23 : Val) (callkw25 : Val) (sm27 : Val) (sself28 : Val) (sm30 : Val) (sself31 : Val) (call33 : Val) (m36 : Val) (a39 : Val) (res40 : Val) (call42 : Val) (g44 : Val) (call46 : Val) (a49 : Val) (a53 : Val) (g58 : Val) (call60 : Val) (call62 : Val) (m65 : Val) (call67 : Val) (kw24 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_retrlines_L444_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sendcmd" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "TYPE A"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "transfercmd" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt18) (call17) "makefile" (m20)) →
    (ConcreteAttrRead2 (rt18) (arg0) "encoding" (a23)) →
    (kwNames (k_3) (rt18) = .ok kw24 (rt18)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.str "r", a23])) (kw24) (rt18) (rt26) (callkw25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw25) (specialName 1) (rt26) (rt29) (some (sm27, sself28))) →
    (ConcreteExtLookupSpecial ext (callkw25) (specialName 0) (rt29) (rt32) (some (sm30, sself31))) →
    (ConcreteExtCall2 ext (sm30) ((withSelf (sself31) [])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt34) (call33) "readline" (m36)) →
    (ConcreteAttrRead2 (rt34) (arg0) "maxline" (a39)) →
    (ConcreteBinOp2 (rt34) 0 (a39) (Val.int 1) (res40)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [res40])) ([]) (rt34) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt43) f "len" (g44)) →
    (ConcreteExtCall2 ext (g44) ((withSelf (.null) [call42])) ([]) (rt43) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteAttrRead2 (rt47) (arg0) "maxline" (a49)) →
    (ConcreteCompare 148 (call46) (a49) (.bool false)) →
    (ConcreteAttrRead2 (rt47) (arg0) "debugging" (a53)) →
    (ConcreteCompare 148 (a53) (Val.int 2) (.bool false)) →
    (ConcreteTruthy (rt47) (call42) false) →
    (ConcreteGlobalRead (rt47) f "_SSLSocket" (g58)) →
    ((g58 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm27) ((withSelf (sself28) [.none, .none, .none])) ([]) (rt47) (rt61) (call60)) →
    (rt61.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt61) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteMethodRead (rt63) (arg0) "voidresp" (m65)) →
    (ConcreteExtCall2 ext (m65) ((withSelf (.null) [])) ([]) (rt63) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 75) f none rt = .ok (call67) { rt68 with pyRecursionRemaining := (rt68).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 rt10 rt13 rt16 rt18 rt26 rt29 rt32 rt34 rt43 rt47 rt61 rt63 rt68 k_3 arg2 arg0 m2 call4 m7 arg1 call9 sm11 sself12 sm14 sself15 call17 m20 a23 callkw25 sm27 sself28 sm30 sself31 call33 m36 a39 res40 call42 g44 call46 a49 a53 g58 call60 call62 m65 call67 kw24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13 hls_14 hls_15 hcall_2 hp_19 hp_20 hgm_21 hga_22 hp_23 hcall_3 hp_27 hls_28 hls_29 hcall_4 hp_33 hp_34 hgm_35 hga_36 hbo_37 hcall_5 hp_41 hp_42 hlg_43 hcall_6 hp_47 hga_48 hcm_49 hga_50 hcm_51 htr_52 hlg_53 hp_54 hcall_7 hp_58 hcall_8 hp_62 hgm_63 hcall_9 hp_67
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt19 := rt18
  let rt22 := rt19
  let rt35 := rt34
  let rt38 := rt35
  let rt41 := rt38
  let rt45 := rt43
  let rt48 := rt47
  let rt50 := rt48
  let rt52 := rt50
  let rt54 := rt52
  let rt57 := rt54
  let rt59 := rt57
  let rt64 := rt63
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_retrlines_L444_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt13 rt16 rt18 rt19 rt22 rt26 rt29 rt32 rt34 rt35 rt38 rt41 rt43 rt45 rt47 rt48 rt50 rt52 rt54 rt57 rt59 rt61 rt63 rt64 rt68 k_3 arg2 arg0 m2 .null call4 m7 .null arg1 call9 sm11 sself12 sm14 sself15 call17 m20 .null a23 callkw25 sm27 sself28 sm30 sself31 call33 m36 .null a39 res40 call42 g44 call46 a49 a53 g58 call60 call62 m65 .null call67 kw24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_28) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 hp_42 (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_47 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_51) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_52) (concrete_loadGlobal_of_read _ _ _ _ hlg_53) hp_54 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_58 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_63) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_67

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt22 : Rt) (rt26 : Rt) (rt31 : Rt) (rt38 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (g19 : Val) (call21 : Val) (arg1 : Val) (g23 : Val) (arg2 : Val) (call25 : Val) (m28 : Val) (call30 : Val) (res32 : Val) (m35 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_sendeprt_L298_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "af" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "AF_INET" (a6)) →
    (ConcreteCompare 88 (a2) (a6) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "af" (a10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "AF_INET6" (a14)) →
    (ConcreteCompare 88 (a10) (a14) (.bool false)) →
    (ConcreteCompare 88 (Val.int 0) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "repr" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "repr" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg2])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead ({ rt26 with heap := (rt26).heap.push (.list ([.str "", call21, arg1, call25, .str ""] : List Val).toArray) }) (.str "|") "join" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [.ref (rt26).heap.size])) ([]) ({ rt26 with heap := (rt26).heap.push (.list ([.str "", call21, arg1, call25, .str ""] : List Val).toArray) }) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteBinOp2 (rt31) 0 (.str "EPRT ") (call30) (res32)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt31) (arg0) "voidcmd" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [res32])) ([]) (rt31) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (call37) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt22 rt26 rt31 rt38 arg0 a2 g3 a6 a10 g11 a14 g19 call21 arg1 g23 arg2 call25 m28 call30 res32 m35 call37 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hlg_5 hga_6 hcm_7 hga_8 hlg_9 hga_10 hcm_11 hcm_12 hlg_13 hcall_0 hp_17 hlg_18 hcall_1 hp_22 hp_23 hgm_24 hcall_2 hp_28 hbo_29 hp_30 hgm_31 hcall_3 hp_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt17 := rt15
  let rt20 := rt17
  let rt24 := rt22
  let rt27 := { rt26 with heap := (rt26).heap.push (.list ([.str "", call21, arg1, call25, .str ""] : List Val).toArray) }
  let rt33 := rt31
  let rt34 := rt33
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_sendeprt_L298_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt12 rt13 rt15 rt17 rt20 rt22 rt24 rt26 rt27 rt31 rt33 rt34 rt38 arg0 a2 g3 a6 a10 g11 a14 g19 call21 arg1 g23 arg2 call25 m28 .null call30 res32 m35 .null call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (k_2 : Val) (k_4 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (res4 : Val) (call6 : Val) (res8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_size_L621_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sendcmd" (m2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "SIZE ") (arg1) (res4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt7) 26 (call6) (k_2) (res8)) →
    (ConcreteCompare 88 (res8) (.str "213") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt7 k_2 k_4 arg0 m2 arg1 res4 call6 res8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hbo_3 hcall_0 hp_7 hp_8 hbo_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_size_L621_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 k_2 k_4 arg0 m2 .null arg1 res4 call6 res8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt23 : Rt) (rt29 : Rt) (rt34 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (arg5 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (arg2 : Val) (m20 : Val) (arg3 : Val) (call22 : Val) (g26 : Val) (call28 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_storbinary_L479_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[5]? = some arg5) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "voidcmd" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "TYPE I"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "transfercmd" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1, arg5])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt18) (arg2) "read" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [arg3])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt23) (call22) false) →
    (ConcreteGlobalRead (rt23) f "_SSLSocket" (g26)) →
    ((g26 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt23) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "voidresp" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt5 rt10 rt13 rt16 rt18 rt23 rt29 rt34 arg0 m2 call4 m7 arg1 arg5 call9 sm11 sself12 sm14 sself15 call17 arg2 m20 arg3 call22 g26 call28 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14 hls_15 hls_16 hcall_2 hp_20 hp_21 hgm_22 hcall_3 hp_26 hp_27 htr_28 hlg_29 hp_30 hcall_4 hp_34 hgm_35 hcall_5 hp_39
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt19 := rt18
  let rt25 := rt23
  let rt27 := rt25
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_storbinary_L479_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt13 rt16 rt18 rt19 rt23 rt25 rt27 rt29 rt30 rt34 arg0 m2 .null call4 m7 .null arg1 arg5 call9 sm11 sself12 sm14 sself15 call17 arg2 m20 .null arg3 call22 g26 call28 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) hp_30 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt27 : Rt) (rt31 : Rt) (rt41 : Rt) (rt46 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (arg2 : Val) (m20 : Val) (a23 : Val) (res24 : Val) (call26 : Val) (g28 : Val) (call30 : Val) (a33 : Val) (g38 : Val) (call40 : Val) (m43 : Val) (call45 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_storlines_L505_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "voidcmd" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "TYPE A"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "transfercmd" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt18) (arg2) "readline" (m20)) →
    (ConcreteAttrRead2 (rt18) (arg0) "maxline" (a23)) →
    (ConcreteBinOp2 (rt18) 0 (a23) (Val.int 1) (res24)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [res24])) ([]) (rt18) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "len" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [call26])) ([]) (rt27) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteAttrRead2 (rt31) (arg0) "maxline" (a33)) →
    (ConcreteCompare 148 (call30) (a33) (.bool false)) →
    (ConcreteTruthy (rt31) (call26) false) →
    (ConcreteGlobalRead (rt31) f "_SSLSocket" (g38)) →
    ((g38 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt31) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteMethodRead (rt41) (arg0) "voidresp" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [])) ([]) (rt41) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (call45) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt5 rt10 rt13 rt16 rt18 rt27 rt31 rt41 rt46 arg0 m2 call4 m7 arg1 call9 sm11 sself12 sm14 sself15 call17 arg2 m20 a23 res24 call26 g28 call30 a33 g38 call40 m43 call45 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12 hls_13 hls_14 hcall_2 hp_18 hp_19 hgm_20 hga_21 hbo_22 hcall_3 hp_26 hp_27 hlg_28 hcall_4 hp_32 hga_33 hcm_34 htr_35 hlg_36 hp_37 hcall_5 hp_41 hgm_42 hcall_6 hp_46
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt19 := rt18
  let rt22 := rt19
  let rt25 := rt22
  let rt29 := rt27
  let rt32 := rt31
  let rt34 := rt32
  let rt37 := rt34
  let rt39 := rt37
  let rt42 := rt41
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_storlines_L505_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt13 rt16 rt18 rt19 rt22 rt25 rt27 rt29 rt31 rt32 rt34 rt37 rt39 rt41 rt42 rt46 arg0 m2 .null call4 m7 .null arg1 call9 sm11 sself12 sm14 sself15 call17 arg2 m20 .null a23 res24 call26 g28 call30 a33 g38 call40 m43 .null call45
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_13) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) hp_37 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_46

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (res6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_voidresp_L257_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getresp" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt5) 26 (call4) (k_1) (res6)) →
    (ConcreteCompare 119 (res6) (.str "2") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt5 k_1 arg0 m2 call4 res6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hbo_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_FTP_voidresp_L257_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 k_1 arg0 m2 .null call4 res6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (k_1 : Val) (arg0 : Val) (res1 : Val) (g5 : Val) (g7 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_parse150_L792_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (k_1) (res1)) →
    (ConcreteCompare 119 (res1) (.str "150") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_150_re" (g5)) →
    ((g5 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_150_re" (g7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "match" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt13) (call12) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt13 k_1 arg0 res1 g5 g7 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hcm_2 hlg_3 hp_4 hlg_5 hgm_6 hcall_0 hp_10 hp_11 htr_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22v.w22v_Lib_ftplib_py_parse150_L792_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt13 rt15 k_1 arg0 res1 g5 g7 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (k_6 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_ftpcp_L879_code k_4 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 k_4 k_6 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_ftpcp_L879_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 k_6 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt20 : Rt) (rt27 : Rt) (rt33 : Rt) (rt41 : Rt) (k_1 : Val) (k_5 : Val) (arg0 : Val) (res1 : Val) (g5 : Val) (g7 : Val) (m10 : Val) (call12 : Val) (m17 : Val) (call19 : Val) (m22 : Val) (res24 : Val) (call26 : Val) (g28 : Val) (res30 : Val) (call32 : Val) (res34 : Val) (g36 : Val) (res38 : Val) (call40 : Val) (res42 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_parse227_L812_code k_1 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (k_1) (res1)) →
    (ConcreteCompare 119 (res1) (.str "227") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_227_re" (g5)) →
    ((g5 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_227_re" (g7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "search" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteMethodRead (rt13) (call12) "groups" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt20) (.str ".") "join" (m22)) →
    (ConcreteBinOp2 (rt20) 26 (call19) (k_5) (res24)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [res24])) ([]) (rt20) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "int" (g28)) →
    (ConcreteBinOp2 (rt27) 26 (call19) (Val.int 4) (res30)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [res30])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteBinOp2 (rt33) 3 (call32) (Val.int 8) (res34)) →
    (ConcreteGlobalRead (rt33) f "int" (g36)) →
    (ConcreteBinOp2 (rt33) 26 (call19) (Val.int 5) (res38)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [res38])) ([]) (rt33) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteBinOp2 (rt41) 0 (res34) (call40) (res42)) →
    (5 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.ref (rt41).heap.size) { { rt41 with heap := (rt41).heap.push (.tuple ([call26, res42] : List Val).toArray) } with pyRecursionRemaining := ({ rt41 with heap := (rt41).heap.push (.tuple ([call26, res42] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt13 rt20 rt27 rt33 rt41 k_1 k_5 arg0 res1 g5 g7 m10 call12 m17 call19 m22 res24 call26 g28 res30 call32 res34 g36 res38 call40 res42 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hcm_2 hlg_3 hp_4 hlg_5 hgm_6 hcall_0 hp_10 hp_11 htr_12 hgm_13 hcall_1 hp_17 hp_18 hgm_19 hbo_20 hcall_2 hp_24 hp_25 hlg_26 hbo_27 hcall_3 hp_31 hbo_32 hlg_33 hbo_34 hcall_4 hp_38 hbo_39 hp_40
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  let rt16 := rt15
  let rt21 := rt20
  let rt25 := rt21
  let rt29 := rt27
  let rt31 := rt29
  let rt35 := rt33
  let rt37 := rt35
  let rt39 := rt37
  let rt43 := rt41
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_parse227_L812_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt13 rt15 rt16 rt20 rt21 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt43 k_1 k_5 arg0 res1 g5 g7 m10 .null call12 m17 .null call19 m22 .null res24 call26 g28 res30 call32 res34 g36 res38 call40 res42
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) hp_40

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt18 : Rt) (rt43 : Rt) (rt47 : Rt) (rt57 : Rt) (k_1 : Val) (arg0 : Val) (res1 : Val) (m6 : Val) (call8 : Val) (m13 : Val) (res15 : Val) (call17 : Val) (res21 : Val) (res23 : Val) (res25 : Val) (res27 : Val) (res31 : Val) (sl33 : Val) (m36 : Val) (res38 : Val) (res40 : Val) (call42 : Val) (g44 : Val) (call46 : Val) (arg1 : Val) (res50 : Val) (g52 : Val) (res54 : Val) (call56 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_parse229_L831_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (k_1) (res1)) →
    (ConcreteCompare 119 (res1) (.str "229") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "find" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "("])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 18 (call8) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt9) (arg0) "find" (m13)) →
    (ConcreteBinOp2 (rt9) 0 (call8) (Val.int 1) (res15)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.str ")", res15])) ([]) (rt9) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 18 (call17) (Val.int 0) (.bool false)) →
    (ConcreteBinOp2 (rt18) 0 (call8) (Val.int 1) (res21)) →
    (ConcreteBinOp2 (rt18) 26 (arg0) (res21) (res23)) →
    (ConcreteBinOp2 (rt18) 10 (call17) (Val.int 1) (res25)) →
    (ConcreteBinOp2 (rt18) 26 (arg0) (res25) (res27)) →
    (ConcreteCompare 119 (res23) (res27) (.bool false)) →
    (ConcreteBinOp2 (rt18) 0 (call8) (Val.int 1) (res31)) →
    (ConcreteGetItem ({ rt18 with heap := (rt18).heap.push (.slice (res31) (call17) .none) }) (arg0) (.ref (rt18).heap.size) (sl33)) →
    (ConcreteMethodRead ({ rt18 with heap := (rt18).heap.push (.slice (res31) (call17) .none) }) (sl33) "split" (m36)) →
    (ConcreteBinOp2 ({ rt18 with heap := (rt18).heap.push (.slice (res31) (call17) .none) }) 0 (call8) (Val.int 1) (res38)) →
    (ConcreteBinOp2 ({ rt18 with heap := (rt18).heap.push (.slice (res31) (call17) .none) }) 26 (arg0) (res38) (res40)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [res40])) ([]) ({ rt18 with heap := (rt18).heap.push (.slice (res31) (call17) .none) }) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt43) f "len" (g44)) →
    (ConcreteExtCall2 ext (g44) ((withSelf (.null) [call42])) ([]) (rt43) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteCompare 119 (call46) (Val.int 5) (.bool false)) →
    (ConcreteBinOp2 (rt47) 26 (arg1) (Val.int 0) (res50)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt47) f "int" (g52)) →
    (ConcreteBinOp2 (rt47) 26 (call42) (Val.int 3) (res54)) →
    (ConcreteExtCall2 ext (g52) ((withSelf (.null) [res54])) ([]) (rt47) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (6 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 70) f none rt = .ok (.ref (rt57).heap.size) { { rt57 with heap := (rt57).heap.push (.tuple ([res50, call56] : List Val).toArray) } with pyRecursionRemaining := ({ rt57 with heap := (rt57).heap.push (.tuple ([res50, call56] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt9 rt18 rt43 rt47 rt57 k_1 arg0 res1 m6 call8 m13 res15 call17 res21 res23 res25 res27 res31 sl33 m36 res38 res40 call42 g44 call46 arg1 res50 g52 res54 call56 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hcm_3 hgm_4 hcall_0 hp_8 hp_9 hcm_10 hgm_11 hbo_12 hcall_1 hp_16 hp_17 hcm_18 hbo_19 hbo_20 hbo_21 hbo_22 hcm_23 hbo_24 hgi_25 hgm_26 hbo_27 hbo_28 hcall_2 hp_32 hp_33 hlg_34 hcall_3 hp_38 hcm_39 hbo_40 hp_41 hlg_42 hbo_43 hcall_4 hp_47 hp_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt9
  let rt12 := rt10
  let rt16 := rt12
  let rt19 := rt18
  let rt22 := rt19
  let rt24 := rt22
  let rt26 := rt24
  let rt28 := rt26
  let rt29 := rt28
  let rt32 := rt29
  let rt34 := { rt32 with heap := (rt32).heap.push (.slice (res31) (call17) .none) }
  let rt35 := rt34
  let rt39 := rt35
  let rt41 := rt39
  let rt45 := rt43
  let rt48 := rt47
  let rt51 := rt48
  let rt53 := rt51
  let rt55 := rt53
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_parse229_L831_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 rt12 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt29 rt32 rt34 rt35 rt39 rt41 rt43 rt45 rt47 rt48 rt51 rt53 rt55 rt57 k_1 arg0 res1 m6 .null call8 m13 .null res15 call17 res21 res23 res25 res27 res31 sl33 m36 .null res38 res40 call42 g44 call46 arg1 res50 g52 res54 call56
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32 hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_39) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_40) hp_41 (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_47 hp_48

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (res1 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_parse257_L852_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (k_1) (res1)) →
    (ConcreteCompare 119 (res1) (.str "257") (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (k_3) (res5)) →
    (ConcreteCompare 119 (res5) (.str " \"") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt k_1 k_3 arg0 res1 res5 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hcm_2 hbo_3 hcm_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_parse257_L852_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt7 k_1 k_3 arg0 res1 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_4 : Val) (k_6 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_test_L910_code k_2 k_4 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 k_2 k_4 k_6 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_ftplib_py_test_L910_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_4 k_6 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (rt11 : Rt) (rt12 : Rt) (k_0 : Val) (arg0 : Val) (fn2 : Val) (dv5 : Val) (a8 : Val) (dv10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_functools_py_partialmethod__make_unbound_method_L453_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn2 rt3) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn2) : RM Unit) (rt3) = .ok () rt4) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt6) (dv5) "__isabstractmethod__" (a8)) →
    (ConcreteAttrWrite (rt6) (rt9) (fn2) "__isabstractmethod__" (a8)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt9) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (ConcreteAttrWrite (rt11) (rt12) (fn2) "__partialmethod__" (dv10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (fn2) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt1 rt3 rt4 rt6 rt9 rt11 rt12 k_0 arg0 fn2 dv5 a8 dv10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hga_8 hsa_9 hp_10 hp_11 hsa_12
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_functools_py_partialmethod__make_unbound_method_L453_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt4 rt6 rt7 rt9 rt11 rt12 k_0 arg0 fn2 dv5 a8 dv10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) hp_10 hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (arg2 : Val) (m9 : Val) (arg3 : Val) (call11 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_genericpath_py__splitext_L167_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rfind" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt5) (arg2) false) →
    (ConcreteMethodRead (rt5) (arg0) "rfind" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg3])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteCompare 148 (call11) (call4) (.bool false)) →
    (ConcreteBinOp2 (rt12) 26 (arg0) (k_1) (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.ref (rt12).heap.size) { { rt12 with heap := (rt12).heap.push (.tuple ([arg0, res15] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([arg0, res15] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt5 rt12 k_1 arg0 m2 arg1 call4 arg2 m9 arg3 call11 res15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 htr_10 hgm_11 hcall_1 hp_15 hp_16 hcm_17 hbo_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_genericpath_py__splitext_L167_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt13 rt16 k_1 arg0 m2 .null arg1 call4 arg2 m9 .null arg3 call11 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard189_bridge_count : Nat := 75
def shard189_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard189_bridge_thm : shard189_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-189"
    pyFile := "Lib/encodings/punycode.py"
    pyFns := ["libBridgesExt_shard_189"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (53 ok, 22 err; 24 pure, 51 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt189.lean"
    status := .proven
    prop := ``shard189_bridge_spec
    thm := some ``shard189_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt189
