import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22c
import PyLean.Bytecode.Wave22d
import PyLean.Bytecode.Wave22e

/-!
PyLean.Tier2.LibBridgesExt181 — Auto-generated ConcreteBridgeExt2 Shards (Shard 181, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt181

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a4 : Val) (sl5 : Val) (a8 : Val) (g9 : Val) (call11 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__get_decoded_chars_L2325_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_decoded_chars_used" (a2)) →
    (2 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_decoded_chars" (a4)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a2) (.none) .none) }) (a4) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a2) (.none) .none) }) (arg0) "_decoded_chars_used" (a8)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a2) (.none) .none) }) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [sl5])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (a2) (.none) .none) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp2 (rt12) 13 (a8) (call11) (res13)) →
    (ConcreteAttrWrite (rt12) (rt15) (arg0) "_decoded_chars_used" (res13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (sl5) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt12 rt15 arg0 a2 arg1 a4 sl5 a8 g9 call11 res13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hp_4 hga_5 hgi_6 hp_7 hga_8 hlg_9 hcall_0 hp_13 hbo_14 hsa_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := { rt3 with heap := (rt3).heap.push (.slice (a2) (.none) .none) }
  let rt7 := rt6
  let rt10 := rt7
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__get_decoded_chars_L2325_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt12 rt14 rt15 arg0 a2 arg1 a4 sl5 a8 g9 call11 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__read_chunk_L2350_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_decoder" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__read_chunk_L2350_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a6 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_L2344_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_decoded_chars_used" (a2)) →
    (ConcreteCompare 18 (a2) (arg1) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_decoded_chars_used" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (a6) (arg1) (res7)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "_decoded_chars_used" (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt9 arg0 a2 arg1 a6 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hga_4 hbo_5 hsa_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_L2344_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt8 rt9 arg0 a2 arg1 a6 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__unpack_cookie_L2402_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "divmod" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper__unpack_cookie_L2402_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (rt20 : Rt) (k_3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (a7 : Val) (m13 : Val) (call15 : Val) (g17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper_read_L2597_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_checkReadable" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ((arg1 : Val) = Val.none) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "_decoder" (a7)) →
    (ConcreteTruthy (rt5) (a7) true) →
    (3 < f.fast.size) →
    (ConcreteCompare 18 (.int (-1)) (Val.int 0) (.bool false)) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "_get_decoded_chars" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.int (-1)])) ([]) (rt5) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "len" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [call15])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteCompare 18 (call19) (.int (-1)) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (call15) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt5 rt16 rt20 k_3 arg0 m2 call4 arg1 a7 m13 call15 g17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hp_8 hga_9 htr_10 hp_11 hcm_12 hp_13 hgm_14 hcall_1 hp_18 hp_19 hlg_20 hcall_2 hp_24 hcm_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := rt16
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper_read_L2597_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt12 rt16 rt18 rt20 rt21 k_3 arg0 m2 .null call4 arg1 a7 m13 .null call15 g17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt22 : Rt) (rt35 : Rt) (rt39 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (m6 : Val) (call8 : Val) (a11 : Val) (a15 : Val) (m19 : Val) (call21 : Val) (res25 : Val) (m30 : Val) (g32 : Val) (call34 : Val) (res36 : Val) (call38 : Val) (sl40 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper_readline_L2638_code)) →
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
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_decoded_chars" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "_decoder" (a11)) →
    (ConcreteTruthy (rt9) (a11) true) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "_readtranslate" (a15)) →
    (ConcreteTruthy (rt9) (a15) true) →
    (ConcreteMethodRead (rt9) (call8) "find" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "\n", Val.int 0])) ([]) (rt9) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteCompare 188 (call21) (Val.int 0) (.bool true)) →
    (ConcreteBinOp2 (rt22) 0 (call21) (Val.int 1) (res25)) →
    (6 < f.fast.size) →
    (ConcreteCompare 188 (.int (-1)) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt22) (arg0) "_rewind_decoded_chars" (m30)) →
    (ConcreteGlobalRead (rt22) f "len" (g32)) →
    (ConcreteExtCall2 ext (g32) ((withSelf (.null) [call8])) ([]) (rt22) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteBinOp2 (rt35) 10 (call34) (res25) (res36)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [res36])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteGetItem ({ rt39 with heap := (rt39).heap.push (.slice (.none) (res25) .none) }) (call8) (.ref (rt39).heap.size) (sl40)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 62) f none rt = .ok (sl40) { { rt39 with heap := (rt39).heap.push (.slice (.none) (res25) .none) } with pyRecursionRemaining := ({ rt39 with heap := (rt39).heap.push (.slice (.none) (res25) .none) }).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt9 rt22 rt35 rt39 arg0 a2 arg1 m6 call8 a11 a15 m19 call21 res25 m30 g32 call34 res36 call38 sl40 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hp_12 hga_13 htr_14 hp_15 hp_16 hga_17 htr_18 hgm_19 hcall_1 hp_23 hp_24 hcm_25 hbo_26 hp_27 hcm_28 hgm_29 hlg_30 hcall_2 hp_34 hbo_35 hcall_3 hp_39 hgi_40
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt9
  let rt13 := rt10
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt29 := rt27
  let rt33 := rt29
  let rt37 := rt35
  let rt41 := { rt39 with heap := (rt39).heap.push (.slice (.none) (res25) .none) }
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper_readline_L2638_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt10 rt13 rt14 rt17 rt18 rt22 rt23 rt26 rt27 rt29 rt33 rt35 rt37 rt39 rt41 arg0 a2 arg1 m6 .null call8 a11 a15 m19 .null call21 res25 m30 .null g32 call34 res36 call38 sl40
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) hp_27 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_39 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_40)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt12 : Rt) (rt28 : Rt) (rt33 : Rt) (rt35 : Rt) (rt42 : Rt) (rt44 : Rt) (rt49 : Rt) (rt51 : Rt) (rt52 : Rt) (rt54 : Rt) (rt60 : Rt) (k_0 : Val) (arg0 : Val) (fn2 : Val) (dv5 : Val) (a8 : Val) (dv11 : Val) (a14 : Val) (arg2 : Val) (g17 : Val) (g21 : Val) (arg1 : Val) (dv27 : Val) (m30 : Val) (call32 : Val) (dv34 : Val) (a37 : Val) (m39 : Val) (call41 : Val) (dv43 : Val) (m46 : Val) (call48 : Val) (dv50 : Val) (dv53 : Val) (a56 : Val) (call59 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper_seek_L2522_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn2 rt3) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn2) : RM Unit) (rt3) = .ok () rt4) →
    (3 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt6) (dv5) "closed" (a8)) →
    (ConcreteTruthy (rt6) (a8) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt6) = .ok dv11 rt12) →
    ((dv11 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt12) (dv11) "_seekable" (a14)) →
    (ConcreteTruthy (rt12) (a14) true) →
    (ConcreteGlobalRead (rt12) f "SEEK_CUR" (g17)) →
    (ConcreteCompare 88 (arg2) (g17) (.bool false)) →
    (ConcreteGlobalRead (rt12) f "SEEK_END" (g21)) →
    (ConcreteCompare 88 (arg2) (g21) (.bool true)) →
    (ConcreteCompare 119 (arg1) (Val.int 0) (.bool false)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt12) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt28) (dv27) "flush" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt33) = .ok dv34 rt35) →
    ((dv34 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt35) (dv34) "buffer" (a37)) →
    (ConcreteMethodRead (rt35) (a37) "seek" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [Val.int 0, arg2])) ([]) (rt35) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (4 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt42) = .ok dv43 rt44) →
    ((dv43 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt44) (dv43) "_set_decoded_chars" (m46)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [.str ""])) ([]) (rt44) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt49) = .ok dv50 rt51) →
    ((dv50 : Val) ≠ Val.null) →
    (ConcreteAttrWrite (rt51) (rt52) (dv50) "_snapshot" (.none)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt52) = .ok dv53 rt54) →
    ((dv53 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt54) (dv53) "_decoder" (a56)) →
    (ConcreteTruthy (rt54) (a56) false) →
    (ConcreteExtCall2 ext (fn2) ((withSelf (.null) [call41])) ([]) (rt54) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (call41) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt1 rt3 rt4 rt6 rt12 rt28 rt33 rt35 rt42 rt44 rt49 rt51 rt52 rt54 rt60 k_0 arg0 fn2 dv5 a8 dv11 a14 arg2 g17 g21 arg1 dv27 m30 call32 dv34 a37 m39 call41 dv43 m46 call48 dv50 dv53 a56 call59 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hga_10 htr_11 hp_12 hp_13 hga_14 htr_15 hlg_16 hcm_17 hlg_18 hcm_19 hcm_20 hp_21 hp_22 hgm_23 hcall_0 hp_27 hp_28 hp_29 hga_30 hgm_31 hcall_1 hp_35 hp_36 hp_37 hp_38 hgm_39 hcall_2 hp_43 hp_44 hp_45 hsa_46 hp_47 hp_48 hga_49 htr_50 hcall_3 hp_54
  let rt7 := rt6
  let rt10 := rt7
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt19 := rt18
  let rt22 := rt19
  let rt23 := rt22
  let rt25 := rt23
  let rt29 := rt28
  let rt36 := rt35
  let rt38 := rt36
  let rt45 := rt44
  let rt55 := rt54
  let rt58 := rt55
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py_TextIOWrapper_seek_L2522_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt7 rt10 rt12 rt13 rt16 rt18 rt19 rt22 rt23 rt25 rt28 rt29 rt33 rt35 rt36 rt38 rt42 rt44 rt45 rt49 rt51 rt52 rt54 rt55 rt58 rt60 k_0 arg0 fn2 dv5 a8 dv11 a14 arg2 g17 g21 arg1 dv27 m30 .null call32 dv34 a37 m39 .null call41 dv43 m46 .null call48 dv50 dv53 a56 call59
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_27 hp_28 hp_29 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_35 hp_36 hp_37 hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_43 hp_44 hp_45 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) hp_47 hp_48 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_50) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_54

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (res3 : Val) (g5 : Val) (res9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py__new_buffersize_L1490_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 148 (arg0) (.int (65536)) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.int (256)) (arg0) (res3)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEFAULT_BUFFER_SIZE" (g5)) →
    (ConcreteCompare 18 (res3) (g5) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg0) (res3) (res9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (res9) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt arg0 res3 g5 res9 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hbo_2 hp_3 hlg_4 hcm_5 hbo_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyio_py__new_buffersize_L1490_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 rt7 rt10 arg0 res3 g5 res9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt9 : Rt) (k_1 : Val) (k_6 : Val) (arg1 : Val) (arg11 : Val) (arg12 : Val) (arg13 : Val) (arg14 : Val) (arg15 : Val) (ev8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py__dec_str_to_int_inner_L271_code k_1 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    (f.fast[13]? = some arg13) →
    (f.fast[14]? = some arg14) →
    (f.fast[15]? = some arg15) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg11)) } = rt2) →
    (11 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg12)) } = rt3) →
    (12 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg13)) } = rt4) →
    (13 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg14)) } = rt5) →
    (14 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg15)) } = rt6) →
    (15 < f.fast.size) →
    (cellSet (Val.ref (rt1).heap.size) (.int (100000)) (rt6) = .ok () rt7) →
    (ConcreteGlobalMiss (rt7) (rt9) f "decimal" (ev8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .error (.exc (ev8)) (excFinalRt P { f with instrPtr := 10 } (ev8) (rt9))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 k_1 k_6 arg1 arg11 arg12 arg13 arg14 arg15 ev8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hlge_19
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py__dec_str_to_int_inner_L271_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 k_1 k_6 arg1 arg11 arg12 arg13 arg14 arg15 ev8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_19)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt16 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py_int_from_string_L389_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rstrip" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (call4) "replace" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "_", .str ""])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_str_to_int_inner" (g11)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "len" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call9])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteCompare 188 (call15) (.int (2000000)) (.bool false)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call9])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt5 rt10 rt16 rt20 arg0 m2 call4 m7 call9 g11 g13 call15 call19 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hp_11 hlg_12 hp_13 hlg_14 hcall_2 hp_18 hcm_19 hcall_3 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt14 := rt12
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py_int_from_string_L389_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 rt17 rt20 arg0 m2 .null call4 m7 .null call9 g11 g13 call15 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt22 : Rt) (rt25 : Rt) (rt28 : Rt) (rt30 : Rt) (rt35 : Rt) (rt39 : Rt) (rt41 : Rt) (rt43 : Rt) (rt45 : Rt) (rt46 : Rt) (rt50 : Rt) (rt52 : Rt) (rt56 : Rt) (k_1 : Val) (k_2 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (mod5 : Val) (impv7 : Val) (fn11 : Val) (g15 : Val) (a18 : Val) (g19 : Val) (call21 : Val) (sm23 : Val) (sself24 : Val) (sm26 : Val) (sself27 : Val) (call29 : Val) (arg0 : Val) (m32 : Val) (call34 : Val) (g36 : Val) (dv38 : Val) (call40 : Val) (dv42 : Val) (call44 : Val) (dv49 : Val) (call51 : Val) (call55 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py_int_to_decimal_L139_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg6)) } = rt3) →
    (6 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg7)) } = rt4) →
    (7 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "decimal" (k_1) (Val.int 0) (rt4) (rt6) (mod5)) →
    (ConcreteExtIsLazyImport ext (mod5) (rt6) (rt6) false) →
    (ConcreteExtImportFrom ext (mod5) "Decimal" (rt6) (rt8) (impv7)) →
    (cellSet (Val.ref (rt1).heap.size) (impv7) (rt8) = .ok () rt9) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (Val.int 200) (rt9) = .ok () rt10) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt10 with heap := (rt10).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref (rt3).heap.size] : List Val).toArray) }) = .ok fn11 rt12) →
    ((setFuncAttrBody 8 (.ref (rt10).heap.size) (fn11) : RM Unit) (rt12) = .ok () rt13) →
    (cellSet (Val.ref (rt2).heap.size) (fn11) (rt13) = .ok () rt14) →
    (ConcreteGlobalRead (rt14) f "decimal" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "localcontext" (a18)) →
    (ConcreteGlobalRead (rt14) f "_unbounded_dec_context" (g19)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [g19])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call21) (specialName 1) (rt22) (rt25) (some (sm23, sself24))) →
    (ConcreteExtLookupSpecial ext (call21) (specialName 0) (rt25) (rt28) (some (sm26, sself27))) →
    (ConcreteExtCall2 ext (sm26) ((withSelf (sself27) [])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "bit_length" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt35) f "compute_powers" (g36)) →
    (cellGet (Val.ref (rt1).heap.size) (rt35) = .ok dv38 rt39) →
    ((dv38 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (dv38) ((withSelf (.null) [Val.int 2])) ([]) (rt39) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt41) = .ok dv42 rt43) →
    ((dv42 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [call34, call40, dv42])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (cellSet (Val.ref (rt3).heap.size) (call44) (rt45) = .ok () rt46) →
    (ConcreteCompare 18 (arg0) (Val.int 0) (.bool false)) →
    (2 < f.fast.size) →
    (cellGet (Val.ref (rt2).heap.size) (rt46) = .ok dv49 rt50) →
    ((dv49 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (dv49) ((withSelf (.null) [arg0, call34])) ([]) (rt50) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt52) (.bool false) false) →
    (ConcreteExtCall2 ext (sm23) ((withSelf (sself24) [.none, .none, .none])) ([]) (rt52) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 69) f none rt = .ok (call51) { rt56 with pyRecursionRemaining := (rt56).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt6 rt8 rt9 rt10 rt12 rt13 rt14 rt22 rt25 rt28 rt30 rt35 rt39 rt41 rt43 rt45 rt46 rt50 rt52 rt56 k_1 k_2 arg4 arg5 arg6 arg7 mod5 impv7 fn11 g15 a18 g19 call21 sm23 sself24 sm26 sself27 call29 arg0 m32 call34 g36 dv38 call40 dv42 call44 dv49 call51 call55 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 him_13 hlz_14 hif_15 hp_16 hp_17 hp_18 hp_19 hp_20 hlg_21 hga_22 hlg_23 hcall_0 hp_27 hls_28 hls_29 hcall_1 hp_33 hgm_34 hcall_2 hp_38 hp_39 hlg_40 hp_41 hp_42 hcall_3 hp_46 hp_47 hp_48 hcall_4 hp_52 hp_53 hcm_54 hp_55 hp_56 hp_57 hcall_5 hp_61 hp_62 htr_63 hcall_6 hp_67
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt31 := rt30
  let rt37 := rt35
  let rt47 := rt46
  let rt54 := rt52
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py_int_to_decimal_L139_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt6 rt8 rt9 rt10 rt12 rt13 rt14 rt16 rt17 rt20 rt22 rt25 rt28 rt30 rt31 rt35 rt37 rt39 rt41 rt43 rt45 rt46 rt47 rt50 rt52 rt54 rt56 k_1 k_2 arg4 arg5 arg6 arg7 mod5 impv7 fn11 g15 a18 g19 call21 sm23 sself24 sm26 sself27 call29 arg0 m32 .null call34 g36 dv38 call40 dv42 call44 dv49 call51 call55
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_13 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_14) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_15) hp_16 hp_17 hp_18 hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_27 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_28) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_29) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_38 hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) hp_41 hp_42 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_46 hp_47 hp_48 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_52 hp_53 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_54) hp_55 hp_56 hp_57 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_61 hp_62 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_63) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_67

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (g9 : Val) (m12 : Val) (call14 : Val) (call16 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py_str_to_int_L402_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "re" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "match" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "\\s*([+-]?)([0-9_]+)\\s*", arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "int_from_string" (g9)) →
    (ConcreteMethodRead (rt6) (call5) "group" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [Val.int 2])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [call14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt17) (call5) "group" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [Val.int 1])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteCompare 88 (call21) (.str "-") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call16) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt6 rt15 rt17 rt22 g1 a4 arg0 call5 g9 m12 call14 call16 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 htr_8 hlg_9 hgm_10 hcall_1 hp_14 hcall_2 hp_18 hp_19 hgm_20 hcall_3 hp_24 hcm_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt18 := rt17
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pylong_py_str_to_int_L402_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt22 rt23 g1 a4 arg0 call5 g9 m12 .null call14 call16 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (arg1 : Val) (fmt3 : Val) (arg2 : Val) (fmt5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl__module_completer_py_ModuleCompleter_format_completion_L279_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (.str "") (.bool true)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (∀ sv, (arg2 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg2) (.null) (rt4) (rt6) (fmt5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.str (String.join (([fmt3, fmt5] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt4 rt6 arg1 fmt3 arg2 fmt5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hp_3 hfm_4 hp_5 hfm_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl__module_completer_py_ModuleCompleter_format_completion_L279_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 arg1 fmt3 arg2 fmt5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) hp_3 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (g8 : Val) (a11 : Val) (a15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl__module_completer_py_TokenQueue_pop_name_L558_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pop" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (call4) "type" (a7)) →
    (ConcreteGlobalRead (rt5) f "token" (g8)) →
    (ConcreteAttrRead2 (rt5) (g8) "NAME" (a11)) →
    (ConcreteCompare 119 (a7) (a11) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (call4) "string" (a15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (a15) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 g8 a11 a15 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 hlg_8 hga_9 hcm_10 hga_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl__module_completer_py_TokenQueue_pop_name_L558_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt12 rt14 arg0 m2 .null call4 a7 g8 a11 a15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (arg1 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl__module_completer_py_TokenQueue_pop_string_L569_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pop" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (call4) "string" (a7)) →
    (ConcreteCompare 119 (a7) (arg1) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (call4) "string" (a11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (a11) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 arg1 a11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hcm_9 hga_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl__module_completer_py_TokenQueue_pop_string_L569_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 arg0 m2 .null call4 a7 arg1 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_KillCommand_kill_range_L64_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_KillCommand_kill_range_L64_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_delete_do_L431_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "reader" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_delete_do_L431_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (a10 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_digit_arg_do_L113_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "event" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (.int (-1)) (res5)) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (res5) (.str "-") (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "arg" (a10)) →
    ((a10 : Val) = Val.none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (a2) "arg" (.int (-1))) →
    (ConcreteMethodRead (rt11) (a2) "invalidate_prompt" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt11 rt16 arg0 a2 a4 res5 a10 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hbo_4 hp_5 hcm_6 hga_7 hp_8 hsa_9 hgm_10 hcall_0 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_digit_arg_do_L113_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt11 rt12 rt16 arg0 a2 a4 res5 a10 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (res7 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_transpose_characters_do_L397_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "buffer" (a4)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "pos" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (a6) (Val.int 1) (res7)) →
    (3 < f.fast.size) →
    (ConcreteCompare 18 (res7) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "error" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "cannot transpose at start of buffer"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt15 arg0 a2 a4 a6 res7 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hga_5 hbo_6 hp_7 hcm_8 hgm_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_commands_py_transpose_characters_do_L397_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt9 rt11 rt15 arg0 a2 a4 a6 res7 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (a10 : Val) (res11 : Val) (m16 : Val) (res18 : Val) (a21 : Val) (sl22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_completing_reader_py_CompletingReader_get_stem_L318_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "syntax_table" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "reader" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "SYNTAX_WORD" (a6)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a8)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (a10) (Val.int 1) (res11)) →
    (4 < f.fast.size) →
    (ConcreteCompare 188 (res11) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") "join" (m16)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res11) (Val.int 1) (res18)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a21)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (res18) (a21) .none) }) (a8) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl22)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [sl22])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (res18) (a21) .none) }) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt25 arg0 a2 g3 a6 a8 a10 res11 m16 res18 a21 sl22 call24 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hga_4 hp_5 hga_6 hp_7 hga_8 hbo_9 hp_10 hcm_11 hgm_12 hbo_13 hga_14 hgi_15 hcall_0 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt19 := rt15
  let rt20 := rt19
  let rt23 := { rt20 with heap := (rt20).heap.push (.slice (res18) (a21) .none) }
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_completing_reader_py_CompletingReader_get_stem_L318_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt12 rt13 rt15 rt19 rt20 rt23 rt25 arg0 a2 g3 a6 a8 a10 res11 m16 .null res18 a21 sl22 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (arg1 : Val) (sl11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_completing_reader_py_left_align_L64_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "stripcolor" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call3])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 148 (call7) (arg1) (.bool true)) →
    (ConcreteGetItem ({ rt8 with heap := (rt8).heap.push (.slice (.none) (arg1) .none) }) (call3) (.ref (rt8).heap.size) (sl11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (sl11) { { rt8 with heap := (rt8).heap.push (.slice (.none) (arg1) .none) } with pyRecursionRemaining := ({ rt8 with heap := (rt8).heap.push (.slice (.none) (arg1) .none) }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt4 rt8 g1 arg0 call3 g5 call7 arg1 sl11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13 hgi_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt9 := rt8
  let rt12 := { rt9 with heap := (rt9).heap.push (.slice (.none) (arg1) .none) }
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_completing_reader_py_left_align_L64_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg0 call3 g5 call7 arg1 sl11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_14)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt13 : Rt) (rt16 : Rt) (rt17 : Rt) (rt22 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (g5 : Val) (a8 : Val) (m10 : Val) (arg0 : Val) (arg1 : Val) (call12 : Val) (arg2 : Val) (arg3 : Val) (a19 : Val) (a24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_fancycompleter_py_Completer___init___L61_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "_pyrepl" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "readline" (rt2) (rt4) (impv3)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "rlcompleter" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "Completer" (a8)) →
    (ConcreteMethodRead (rt4) (a8) "__init__" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0, arg1])) ([]) (rt4) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteCompare 88 (arg2) (.str "auto") (.bool false)) →
    (ConcreteAttrWrite (rt13) (rt16) (arg0) "use_colors" (arg2)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "consider_getitems" (arg3)) →
    (ConcreteAttrRead2 (rt17) (arg0) "use_colors" (a19)) →
    (ConcreteTruthy (rt17) (a19) false) →
    (ConcreteAttrWrite (rt17) (rt22) (arg0) "theme" (.none)) →
    (ConcreteAttrRead2 (rt22) (arg0) "consider_getitems" (a24)) →
    (ConcreteTruthy (rt22) (a24) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt2 rt4 rt13 rt16 rt17 rt22 k_1 mod1 impv3 g5 a8 m10 arg0 arg1 call12 arg2 arg3 a19 a24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 him_4 hlz_5 hif_6 hp_7 hlg_8 hga_9 hgm_10 hcall_0 hp_14 hcm_15 hsa_16 hsa_17 hga_18 htr_19 hsa_20 hga_21 htr_22
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt14 := rt13
  let rt18 := rt17
  let rt21 := rt18
  let rt23 := rt22
  let rt26 := rt23
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_fancycompleter_py_Completer___init___L61_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt13 rt14 rt16 rt17 rt18 rt21 rt22 rt23 rt26 k_1 mod1 impv3 g5 a8 m10 .null arg0 arg1 call12 arg2 arg3 a19 a24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_5) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg1 : Val) (arg2 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_fancycompleter_py_Completer_complete_L92_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (.str "") (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (k_1) (arg2) (res3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (res3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt k_1 arg1 arg2 res3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hbo_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_fancycompleter_py_Completer_complete_L92_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 k_1 arg1 arg2 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt18 : Rt) (rt26 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (res9 : Val) (res11 : Val) (m15 : Val) (call17 : Val) (a20 : Val) (g21 : Val) (a24 : Val) (call25 : Val) (res27 : Val) (res29 : Val) (res31 : Val) (sl33 : Val) (a36 : Val) (res37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_isearch_add_character_do_L171_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "buffer" (a4)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "isearch_term" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "event" (a8)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a8) (.int (-1)) (res9)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (a6) (res9) (res11)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (a2) "isearch_term" (res11)) →
    (ConcreteMethodRead (rt13) (a2) "invalidate_prompt" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrRead2 (rt18) (a2) "pos" (a20)) →
    (ConcreteGlobalRead (rt18) f "len" (g21)) →
    (ConcreteAttrRead2 (rt18) (a2) "isearch_term" (a24)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [a24])) ([]) (rt18) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteBinOp2 (rt26) 0 (a20) (call25) (res27)) →
    (ConcreteBinOp2 (rt26) 10 (res27) (Val.int 1) (res29)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt26) 0 (res29) (Val.int 1) (res31)) →
    (ConcreteGetItem ({ rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) }) (a4) (.ref (rt26).heap.size) (sl33)) →
    (ConcreteAttrRead2 ({ rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) }) (a2) "isearch_term" (a36)) →
    (ConcreteBinOp2 ({ rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) }) 26 (a36) (.int (-1)) (res37)) →
    (ConcreteCompare 119 (sl33) (.ref ({ rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) }).heap.size) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { { { rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) } with heap := ({ rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) }).heap.push (.list ([res37] : List Val).toArray) } with pyRecursionRemaining := ({ { rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) } with heap := ({ rt26 with heap := (rt26).heap.push (.slice (res29) (res31) .none) }).heap.push (.list ([res37] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt13 rt18 rt26 arg0 a2 a4 a6 a8 res9 res11 m15 call17 a20 g21 a24 call25 res27 res29 res31 sl33 a36 res37 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hga_5 hga_6 hbo_7 hbo_8 hsa_9 hgm_10 hcall_0 hp_14 hga_15 hlg_16 hga_17 hcall_1 hp_21 hbo_22 hbo_23 hp_24 hbo_25 hgi_26 hga_27 hbo_28 hcm_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt12 := rt10
  let rt14 := rt13
  let rt19 := rt18
  let rt22 := rt19
  let rt23 := rt22
  let rt28 := rt26
  let rt30 := rt28
  let rt32 := rt30
  let rt34 := { rt32 with heap := (rt32).heap.push (.slice (res29) (res31) .none) }
  let rt35 := rt34
  let rt38 := rt35
  let rt39 := { rt38 with heap := (rt38).heap.push (.list ([res37] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_isearch_add_character_do_L171_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt12 rt13 rt14 rt18 rt19 rt22 rt23 rt26 rt28 rt30 rt32 rt34 rt35 rt38 rt39 arg0 a2 a4 a6 a8 res9 res11 m15 .null call17 a20 g21 a24 call25 res27 res29 res31 sl33 a36 res37
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_isearch_backspace_do_L182_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "isearch_term" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 148 (call7) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt8) (a2) "error" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "nothing to rubout"])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt8 rt15 arg0 a2 g3 a6 call7 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_isearch_backspace_do_L182_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt15 arg0 a2 g3 a6 call7 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_next_history_do_L57_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "historyi" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "history" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 88 (a4) (call9) (.bool true)) →
    (ConcreteMethodRead (rt10) (a2) "error" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "end of history list"])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt10 rt17 arg0 a2 a4 g5 a8 call9 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hlg_4 hga_5 hcall_0 hp_9 hcm_10 hgm_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_next_history_do_L57_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt13 rt17 arg0 a2 a4 g5 a8 call9 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_previous_history_do_L66_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "historyi" (a4)) →
    (ConcreteCompare 88 (a4) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "error" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "start of history list"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt11 arg0 a2 a4 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hcm_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_previous_history_do_L66_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 arg0 a2 a4 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_restore_history_do_L87_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "historyi" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "history" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 119 (a4) (call9) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt10 arg0 a2 a4 g5 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hlg_4 hga_5 hcall_0 hp_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_restore_history_do_L87_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 arg0 a2 a4 g5 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a9 : Val) (a11 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_yank_arg_do_L112_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "last_command" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a6)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (a2) "yank_arg_i" (Val.int 0)) →
    (ConcreteAttrRead2 (rt7) (a2) "historyi" (a9)) →
    (ConcreteAttrRead2 (rt7) (a2) "yank_arg_i" (a11)) →
    (ConcreteCompare 18 (a9) (a11) (.bool true)) →
    (ConcreteMethodRead (rt7) (a2) "error" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "beginning of history list"])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt7 rt18 arg0 a2 a4 a6 a9 a11 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hga_4 hp_5 hsa_6 hga_7 hga_8 hcm_9 hgm_10 hcall_0 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt7
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22c.w22c_Lib__pyrepl_historical_reader_py_yank_arg_do_L112_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt8 rt10 rt12 rt14 rt18 arg0 a2 a4 a6 a9 a11 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt19 : Rt) (arg1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (res16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_historical_reader_py_HistoricalReader_get_item_L284_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "history" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 119 (arg1) (call5) (.bool true)) →
    (ConcreteAttrRead2 (rt6) (arg0) "transient_history" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "get" (m12)) →
    (ConcreteAttrRead2 (rt6) (arg0) "history" (a15)) →
    (ConcreteBinOp2 (rt6) 26 (a15) (arg1) (res16)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1, res16])) ([]) (rt6) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt6 rt19 arg1 g1 arg0 a4 call5 a10 m12 a15 res16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hcm_8 hga_9 hgm_10 hga_11 hbo_12 hcall_1 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_historical_reader_py_HistoricalReader_get_item_L284_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt14 rt17 rt19 arg1 g1 arg0 a4 call5 a10 m12 .null a15 res16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt26 : Rt) (rt33 : Rt) (rt34 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a13 : Val) (g14 : Val) (cmp17 : Val) (m21 : Val) (res23 : Val) (call25 : Val) (m30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_historical_reader_py_HistoricalReader_isearch_next_L385_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isearch_term" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a4)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "historyi" (a6)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_unicode" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "isearch_direction" (a13)) →
    (ConcreteGlobalRead (rt11) f "ISEARCH_DIRECTION_FORWARDS" (g14)) →
    (ConcreteCompare 72 (a13) (g14) (cmp17)) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt11) (cmp17) true) →
    (ConcreteMethodRead (rt11) (call10) "find" (m21)) →
    (ConcreteBinOp2 (rt11) 0 (a4) (Val.int 1) (res23)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [a2, res23])) ([]) (rt11) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 119 (call25) (.int (-1)) (.bool true)) →
    (ConcreteMethodRead (rt26) (arg0) "select_item" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [a6])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "pos" (call25)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt11 rt26 rt33 rt34 arg0 a2 a4 a6 m8 call10 a13 g14 cmp17 m21 res23 call25 m30 call32 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hga_5 hp_6 hgm_7 hcall_0 hp_11 hp_12 hga_13 hlg_14 hcm_15 hp_16 htr_17 hgm_18 hbo_19 hcall_1 hp_23 hp_24 hcm_25 hgm_26 hcall_2 hp_30 hsa_31
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt19 := rt16
  let rt20 := rt19
  let rt24 := rt20
  let rt27 := rt26
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_historical_reader_py_HistoricalReader_isearch_next_L385_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 rt12 rt15 rt16 rt19 rt20 rt24 rt26 rt27 rt29 rt33 rt34 arg0 a2 a4 a6 m8 .null call10 a13 g14 cmp17 m21 .null res23 call25 m30 .null call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt22 : Rt) (rt26 : Rt) (rt32 : Rt) (rt51 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (res15 : Val) (sl17 : Val) (g19 : Val) (call21 : Val) (g23 : Val) (call25 : Val) (g27 : Val) (a30 : Val) (call31 : Val) (arg1 : Val) (cmp42 : Val) (m48 : Val) (call50 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_historical_reader_py_HistoricalReader_search_next_L332_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a2)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_unicode" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "historyi" (a9)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt7) (call6) "rfind" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.str "\n", Val.int 0, a2])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt14) 0 (call13) (Val.int 1) (res15)) →
    (ConcreteGetItem ({ rt14 with heap := (rt14).heap.push (.slice (res15) (a2) .none) }) (call6) (.ref (rt14).heap.size) (sl17)) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead ({ rt14 with heap := (rt14).heap.push (.slice (res15) (a2) .none) }) f "len" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [sl17])) ([]) ({ rt14 with heap := (rt14).heap.push (.slice (res15) (a2) .none) }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "len" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [sl17])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (7 < f.fast.size) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt26) f "len" (g27)) →
    (ConcreteAttrRead2 (rt26) (arg0) "history" (a30)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [a30])) ([]) (rt26) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteCompare 18 (a9) (call31) (.bool false)) →
    (ConcreteTruthy (rt32) (Val.int 0) false) →
    (ConcreteTruthy (rt32) (call21) true) →
    (ConcreteTruthy (rt32) (arg1) false) →
    (ConcreteCompare 72 (a9) (Val.int 0) (cmp42)) →
    (9 < f.fast.size) →
    (ConcreteTruthy (rt32) (cmp42) true) →
    (ConcreteTruthy (rt32) (arg1) false) →
    (ConcreteMethodRead (rt32) (arg0) "error" (m48)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [.str "not found"])) ([]) (rt32) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 69) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt7 rt14 rt22 rt26 rt32 rt51 k_3 arg0 a2 m4 call6 a9 m11 call13 res15 sl17 g19 call21 g23 call25 g27 a30 call31 arg1 cmp42 m48 call50 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hga_10 hp_11 hgm_12 hcall_1 hp_16 hp_17 hbo_18 hgi_19 hp_20 hlg_21 hcall_2 hp_25 hp_26 hlg_27 hcall_3 hp_31 hp_32 hp_33 hlg_34 hga_35 hcall_4 hp_39 hcm_40 htr_41 htr_42 htr_43 hcm_44 hp_45 htr_46 htr_47 hgm_48 hcall_5 hp_52
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt16 := rt14
  let rt18 := { rt16 with heap := (rt16).heap.push (.slice (res15) (a2) .none) }
  let rt20 := rt18
  let rt24 := rt22
  let rt28 := rt26
  let rt29 := rt28
  let rt33 := rt32
  let rt36 := rt33
  let rt38 := rt36
  let rt40 := rt38
  let rt41 := rt40
  let rt44 := rt41
  let rt46 := rt44
  let rt47 := rt46
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_historical_reader_py_HistoricalReader_search_next_L332_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt33 rt36 rt38 rt40 rt41 rt44 rt46 rt47 rt51 k_3 arg0 a2 m4 .null call6 a9 m11 .null call13 res15 sl17 g19 call21 g23 call25 g27 a30 call31 arg1 cmp42 m48 .null call50
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_19) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_40) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_41) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_42) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_44) hp_45 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_46) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_47) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_52

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_keymap_py_parse_keys_L108_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (Val.int 0) (call3) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hcm_8
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_keymap_py_parse_keys_L108_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_4 : Val) (k_6 : Val) (k_7 : Val) (k_8 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_layout_py_layout_content_lines_L144_code k_1 k_2 k_3 k_4 k_6 k_7 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (arg1) (Val.int 0) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "LayoutResult" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "LayoutMap" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [k_8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [k_8, call7, k_8])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt8 rt10 k_1 k_2 k_3 k_4 k_6 k_7 k_8 arg1 g3 g5 call7 call9 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hlg_2 hlg_3 hcall_0 hp_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_layout_py_layout_content_lines_L144_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 k_1 k_2 k_3 k_4 k_6 k_7 k_8 arg1 g3 g5 call7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt24 : Rt) (rt35 : Rt) (rt38 : Rt) (rt41 : Rt) (rt43 : Rt) (rt48 : Rt) (rt50 : Rt) (rt62 : Rt) (rt64 : Rt) (k_5 : Val) (mod1 : Val) (m4 : Val) (call6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (g16 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (g25 : Val) (g27 : Val) (a30 : Val) (callkw34 : Val) (sm36 : Val) (sself37 : Val) (sm39 : Val) (sself40 : Val) (call42 : Val) (m45 : Val) (arg0 : Val) (call47 : Val) (call49 : Val) (g51 : Val) (a54 : Val) (arg1 : Val) (res55 : Val) (res57 : Val) (res59 : Val) (call61 : Val) (call63 : Val) (kw33 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_pager_py_tempfile_pager_L165_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "tempfile" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "TemporaryDirectory" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "os" (g16)) →
    (ConcreteAttrRead2 (rt15) (g16) "path" (a19)) →
    (ConcreteMethodRead (rt15) (a19) "join" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [call14, .str "pydoc.out"])) ([]) (rt15) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "open" (g25)) →
    (ConcreteGlobalRead (rt24) f "sys" (g27)) →
    (ConcreteAttrRead2 (rt24) (g27) "platform" (a30)) →
    (ConcreteCompare 88 (a30) (.str "win32") (.bool false)) →
    (kwNames (k_5) (rt24) = .ok kw33 (rt24)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [call23, .str "w", .str "backslashreplace", .none])) (kw33) (rt24) (rt35) (callkw34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw34) (specialName 1) (rt35) (rt38) (some (sm36, sself37))) →
    (ConcreteExtLookupSpecial ext (callkw34) (specialName 0) (rt38) (rt41) (some (sm39, sself40))) →
    (ConcreteExtCall2 ext (sm39) ((withSelf (sself40) [])) ([]) (rt41) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt43) (call42) "write" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [arg0])) ([]) (rt43) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm36) ((withSelf (sself37) [.none, .none, .none])) ([]) (rt48) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteGlobalRead (rt50) f "os" (g51)) →
    (ConcreteAttrRead2 (rt50) (g51) "system" (a54)) →
    (ConcreteBinOp2 (rt50) 0 (arg1) (.str " \"") (res55)) →
    (ConcreteBinOp2 (rt50) 0 (res55) (call23) (res57)) →
    (ConcreteBinOp2 (rt50) 0 (res57) (.str "\"") (res59)) →
    (ConcreteExtCall2 ext (a54) ((withSelf (.null) [res59])) ([]) (rt50) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt62) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 71) f none rt = .ok (.none) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt2 rt7 rt10 rt13 rt15 rt24 rt35 rt38 rt41 rt43 rt48 rt50 rt62 rt64 k_5 mod1 m4 call6 sm8 sself9 sm11 sself12 call14 g16 a19 m21 call23 g25 g27 a30 callkw34 sm36 sself37 sm39 sself40 call42 m45 arg0 call47 call49 g51 a54 arg1 res55 res57 res59 call61 call63 kw33 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hgm_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hp_15 hlg_16 hga_17 hgm_18 hcall_2 hp_22 hp_23 hlg_24 hlg_25 hga_26 hcm_27 hp_28 hcall_3 hp_32 hls_33 hls_34 hcall_4 hp_38 hp_39 hgm_40 hcall_5 hp_44 hcall_6 hp_48 hlg_49 hga_50 hbo_51 hbo_52 hbo_53 hcall_7 hp_57 hcall_8 hp_61
  let rt3 := rt2
  let rt17 := rt15
  let rt18 := rt17
  let rt20 := rt18
  let rt26 := rt24
  let rt28 := rt26
  let rt29 := rt28
  let rt31 := rt29
  let rt44 := rt43
  let rt52 := rt50
  let rt53 := rt52
  let rt56 := rt53
  let rt58 := rt56
  let rt60 := rt58
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_pager_py_tempfile_pager_L165_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt13 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt29 rt31 rt35 rt38 rt41 rt43 rt44 rt48 rt50 rt52 rt53 rt56 rt58 rt60 rt62 rt64 k_5 mod1 m4 .null call6 sm8 sself9 sm11 sself12 call14 g16 a19 m21 .null call23 g25 g27 a30 callkw34 sm36 sself37 sm39 sself40 call42 m45 .null arg0 call47 call49 g51 a54 arg1 res55 res57 res59 call61 call63 kw33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_27) hp_28 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_33) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 hp_39 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_51) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_52) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_53) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_57 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_61

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_2 : Val) (k_3 : Val) (arg1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader__build_source_lines_L489_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 88 (arg1) (call5) (.bool true)) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (k_3) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt6 k_2 k_3 arg1 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hcm_8 hcm_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader__build_source_lines_L489_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 k_2 k_3 arg1 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (res3 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_bol_L695_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a2)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (arg1) (Val.int 1) (res3)) →
    (1 < f.fast.size) →
    (ConcreteCompare 188 (res3) (Val.int 0) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res3) (Val.int 1) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (res7) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt arg1 arg0 a2 res3 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hbo_5 hp_6 hcm_7 hbo_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_bol_L695_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 arg1 arg0 a2 res3 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_8)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (res11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_bow_L662_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "syntax_table" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a4)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (arg1) (Val.int 1) (res5)) →
    (1 < f.fast.size) →
    (ConcreteCompare 188 (res5) (Val.int 0) (.bool false)) →
    (ConcreteCompare 188 (res5) (Val.int 0) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res5) (Val.int 1) (res11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 26) f none rt = .ok (res11) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt arg1 arg0 a2 a4 res5 res11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5 hp_6 hbo_7 hp_8 hcm_9 hcm_10 hbo_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_bow_L662_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt9 rt12 arg1 arg0 a2 a4 res5 res11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_11)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_eol_L708_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a2)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (call5) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (arg1) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 arg1 arg0 a2 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hlg_5 hcall_0 hp_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_eol_L708_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 arg1 arg0 a2 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_eow_L679_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "syntax_table" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a4)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (call7) (.bool false)) →
    (ConcreteGlobalRead (rt8) f "len" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [a4])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (call13) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (arg1) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt8 rt14 arg1 arg0 a2 a4 g5 call7 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5 hp_6 hlg_7 hcall_0 hp_11 hcm_12 hlg_13 hcall_1 hp_17 hcm_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_eow_L679_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt9 rt12 rt14 rt15 arg1 arg0 a2 a4 g5 call7 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt21 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (a14 : Val) (m16 : Val) (a19 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_pos2xy_L764_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a2)) →
    (ConcreteCompare 58 (Val.int 0) (a2) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 58 (a2) (call9) (.bool true)) →
    (ConcreteAttrRead2 (rt10) (arg0) "layout" (a14)) →
    (ConcreteMethodRead (rt10) (a14) "pos_to_xy" (m16)) →
    (ConcreteAttrRead2 (rt10) (arg0) "pos" (a19)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [a19])) ([]) (rt10) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt10 rt21 arg0 a2 g5 a8 call9 a14 m16 a19 call20 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hga_10 hgm_11 hga_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_reader_py_Reader_pos2xy_L764_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt13 rt15 rt18 rt21 arg0 a2 g5 a8 call9 a14 m16 .null a19 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (a8 : Val) (a10 : Val) (m14 : Val) (res16 : Val) (a19 : Val) (sl20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_stem_L131_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (a4) (Val.int 1) (res5)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "config" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "completer_delims" (a10)) →
    (3 < f.fast.size) →
    (ConcreteCompare 188 (res5) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") "join" (m14)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res5) (Val.int 1) (res16)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a19)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (res16) (a19) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl20)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [sl20])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (res16) (a19) .none) }) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt23 arg0 a2 a4 res5 a8 a10 m14 res16 a19 sl20 call22 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hbo_4 hp_5 hga_6 hga_7 hp_8 hcm_9 hgm_10 hbo_11 hga_12 hgi_13 hcall_0 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := rt11
  let rt17 := rt13
  let rt18 := rt17
  let rt21 := { rt18 with heap := (rt18).heap.push (.slice (res16) (a19) .none) }
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_stem_L131_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt11 rt13 rt17 rt18 rt21 rt23 arg0 a2 a4 res5 a8 a10 m14 .null res16 a19 sl20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (sl5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_trimmed_history_L185_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 188 (arg1) (Val.int 0) (.bool false)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "history" (a4)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (Val.int 0) (.none) .none) }) (a4) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (sl5) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (Val.int 0) (.none) .none) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (Val.int 0) (.none) .none) }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt arg1 arg0 a4 sl5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hp_3 hga_4 hgi_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := { rt3 with heap := (rt3).heap.push (.slice (Val.int 0) (.none) .none) }
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_trimmed_history_L185_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 arg1 arg0 a4 sl5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_5)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper___post_init___L367_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "f_in" (a2)) →
    (ConcreteCompare 88 (a2) (.int (-1)) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "f_out" (a6)) →
    (ConcreteCompare 88 (a6) (.int (-1)) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper___post_init___L367_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper_get_history_item_L502_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_reader" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (call4) "history" (a7)) →
    (2 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 1) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hp_8 hcm_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper_get_history_item_L502_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 arg0 m2 .null call4 a7 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt16 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (arg1 : Val) (g10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper_remove_history_item_L509_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_reader" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (call4) "history" (a7)) →
    (2 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 0) (arg1) (.bool true)) →
    (ConcreteGlobalRead (rt5) f "len" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [a7])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (call12) (.bool true)) →
    (ConcreteDelItem (rt13) (rt16) (a7) (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt5 rt13 rt16 arg0 m2 call4 a7 arg1 g10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hp_8 hcm_9 hlg_10 hcall_1 hp_14 hcm_15 hdi_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := rt8
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper_remove_history_item_L509_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt11 rt13 rt14 rt16 arg0 m2 .null call4 a7 arg1 g10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_16)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt20 : Rt) (rt21 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (arg1 : Val) (g10 : Val) (call12 : Val) (m17 : Val) (arg2 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper_replace_history_item_L517_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_reader" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (call4) "history" (a7)) →
    (3 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 0) (arg1) (.bool true)) →
    (ConcreteGlobalRead (rt5) f "len" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [a7])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (call12) (.bool true)) →
    (ConcreteMethodRead (rt13) (arg0) "_histline" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg2])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteSetItem (rt20) (rt21) (a7) (arg1) (call19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt5 rt13 rt20 rt21 arg0 m2 call4 a7 arg1 g10 call12 m17 arg2 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hga_8 hp_9 hcm_10 hlg_11 hcall_1 hp_15 hcm_16 hgm_17 hcall_2 hp_21 hsi_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := rt8
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__ReadlineWrapper_replace_history_item_L517_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt11 rt13 rt14 rt16 rt20 rt21 arg0 m2 .null call4 a7 arg1 g10 call12 m17 .null arg2 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_22)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__get_previous_line_indent_L239_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool false)) →
    (3 < f.fast.size) →
    (ConcreteCompare 18 (arg1) (arg1) (.bool false)) →
    (ConcreteCompare 88 (arg1) (arg1) (.bool true)) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, .none] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, .none] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hp_3 hcm_4 hcm_5 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__get_previous_line_indent_L239_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) hp_6

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__get_this_line_indent_L229_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (Val.int 0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__get_this_line_indent_L229_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (cmp4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__should_auto_indent_L266_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteCompare 72 (.none) (.str ":") (cmp4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (cmp4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt arg1 cmp4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py__should_auto_indent_L266_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 cmp4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a10 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py_backspace_dedent_do_L334_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "buffer" (a4)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "pos" (a6)) →
    (ConcreteCompare 148 (a6) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a10)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "error" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "can't backspace at start"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt15 arg0 a2 a4 a6 a10 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hga_5 hcm_6 hga_7 hgm_8 hcall_0 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_readline_py_backspace_dedent_do_L334_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt11 rt15 arg0 a2 a4 a6 a10 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_render_py_diff_render_lines_L360_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg0) (arg1) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P f rt k_1 arg0 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_render_py_diff_render_lines_L360_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_1 arg0 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_simple_interact_py__strip_final_indent_L55_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rstrip" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str " \t"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (call8) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (arg0) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt5 rt9 arg0 m2 call4 g6 call8 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hlg_7 hcall_1 hp_11 hp_12 hcm_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_simple_interact_py__strip_final_indent_L55_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 arg0 m2 .null call4 g6 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_L357_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_read_terminfo_file" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_L357_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt16 : Rt) (rt22 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g13 : Val) (call15 : Val) (g17 : Val) (a20 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_L118_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteTruthy (rt6) (arg0) true) →
    (ConcreteContains (rt6) (arg0) (.str "\x00") false) →
    (ConcreteGlobalRead (rt6) f "Path" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0])) ([]) (rt6) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "len" (g17)) →
    (ConcreteAttrRead2 (rt16) (call15) "parts" (a20)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [a20])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteCompare 148 (call21) (Val.int 1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt6 rt16 rt22 g1 arg0 g3 call5 g13 call15 g17 a20 call21 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 htr_8 hct_9 hlg_10 hcall_1 hp_14 hp_15 hlg_16 hga_17 hcall_2 hp_21 hcm_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt19 := rt18
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_L118_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt23 g1 arg0 g3 call5 g13 call15 g17 a20 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (arg1 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_trace_py_trace_text_L37_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 148 (call3) (arg1) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "repr" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt4 rt10 g1 arg0 call3 arg1 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcm_7 hlg_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_trace_py_trace_text_L37_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 g1 arg0 call3 arg1 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_utils_py__ascii_control_repr_L70_code)) →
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
    (ConcreteCompare 18 (call3) (Val.int 32) (.bool false)) →
    (ConcreteCompare 88 (call3) (Val.int 127) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.str "^?") { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hcm_7 hcm_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_utils_py__ascii_control_repr_L70_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (k_2 : Val) (k_3 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_utils_py_wlen_L95_code k_2 k_3)) →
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
    (ConcreteCompare 119 (arg0) (.str "\x1a") (.bool true)) →
    (ConcreteGlobalRead (rt4) f "str_width" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt4 rt12 k_2 k_3 g1 arg0 call3 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hcm_6 hcm_7 hlg_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__pyrepl_utils_py_wlen_L95_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt12 k_2 k_3 g1 arg0 call3 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__sitebuiltins_py__Helper___call___L99_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "pydoc" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__sitebuiltins_py__Helper___call___L99_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__sitebuiltins_py__Printer___init___L35_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "os" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__sitebuiltins_py__Printer___init___L35_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (a17 : Val) (res18 : Val) (res20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__sitebuiltins_py__Printer___repr___L60_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Printer__setup" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_Printer__lines" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "MAXLINES" (a13)) →
    (ConcreteCompare 58 (call10) (a13) (.bool false)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_Printer__name" (a17)) →
    (ConcreteBinOp2 ({ rt11 with heap := (rt11).heap.push (.tuple ([a17] : List Val).toArray) }) 5 (.ref (rt11).heap.size) (Val.int 2) (res18)) →
    (ConcreteBinOp2 ({ rt11 with heap := (rt11).heap.push (.tuple ([a17] : List Val).toArray) }) 6 (.str "Type %s() to see the full %s text") (res18) (res20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (res20) { { rt11 with heap := (rt11).heap.push (.tuple ([a17] : List Val).toArray) } with pyRecursionRemaining := ({ rt11 with heap := (rt11).heap.push (.tuple ([a17] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt5 rt11 arg0 m2 call4 g6 a9 call10 a13 a17 res18 res20 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hlg_6 hga_7 hcall_1 hp_11 hga_12 hcm_13 hga_14 hbo_15 hbo_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt19 := { rt16 with heap := (rt16).heap.push (.tuple ([a17] : List Val).toArray) }
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__sitebuiltins_py__Printer___repr___L60_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt14 rt16 rt19 rt21 arg0 m2 .null call4 g6 a9 call10 a13 a17 res18 res20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__strptime_py_LocaleTime___calc_month_L127_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__strptime_py_LocaleTime___calc_month_L127_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__strptime_py_LocaleTime___calc_weekday_L119_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__strptime_py_LocaleTime___calc_weekday_L119_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (rt20 : Rt) (rt25 : Rt) (rt30 : Rt) (rt35 : Rt) (rt39 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (m17 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (m27 : Val) (call29 : Val) (m32 : Val) (call34 : Val) (g36 : Val) (call38 : Val) (a41 : Val) (g44 : Val) (a47 : Val) (a49 : Val) (g52 : Val) (a55 : Val) (a57 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22d.w22d_Lib__strptime_py_LocaleTime___init___L87_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_getlang" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "lang" (call3)) →
    (ConcreteMethodRead (rt5) (arg0) "_LocaleTime__calc_weekday" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_LocaleTime__calc_month" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteMethodRead (rt15) (arg0) "_LocaleTime__calc_am_pm" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteMethodRead (rt20) (arg0) "_LocaleTime__calc_alt_digits" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteMethodRead (rt25) (arg0) "_LocaleTime__calc_timezone" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "_LocaleTime__calc_date_time" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "_getlang" (g36)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteAttrRead2 (rt39) (arg0) "lang" (a41)) →
    (ConcreteCompare 119 (call38) (a41) (.bool false)) →
    (ConcreteGlobalRead (rt39) f "time" (g44)) →
    (ConcreteAttrRead2 (rt39) (g44) "tzname" (a47)) →
    (ConcreteAttrRead2 (rt39) (arg0) "tzname" (a49)) →
    (ConcreteCompare 119 (a47) (a49) (.bool false)) →
    (ConcreteGlobalRead (rt39) f "time" (g52)) →
    (ConcreteAttrRead2 (rt39) (g52) "daylight" (a55)) →
    (ConcreteAttrRead2 (rt39) (arg0) "daylight" (a57)) →
    (ConcreteCompare 119 (a55) (a57) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt4 rt5 rt10 rt15 rt20 rt25 rt30 rt35 rt39 g1 call3 arg0 m7 call9 m12 call14 m17 call19 m22 call24 m27 call29 m32 call34 g36 call38 a41 g44 a47 a49 g52 a55 a57 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hsa_6 hgm_7 hcall_1 hp_11 hgm_12 hcall_2 hp_16 hgm_17 hcall_3 hp_21 hgm_22 hcall_4 hp_26 hgm_27 hcall_5 hp_31 hgm_32 hcall_6 hp_36 hlg_37 hcall_7 hp_41 hga_42 hcm_43 hlg_44 hga_45 hga_46 hcm_47 hlg_48 hga_49 hga_50 hcm_51
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt16 := rt15
  let rt21 := rt20
  let rt26 := rt25
  let rt31 := rt30
  let rt37 := rt35
  let rt40 := rt39
  let rt42 := rt40
  let rt45 := rt42
  let rt46 := rt45
  let rt48 := rt46
  let rt50 := rt48
  let rt53 := rt50
  let rt54 := rt53
  let rt56 := rt54
  let rt58 := rt56
  have hw := (PyLean.Bytecode.Wave22d.w22d_Lib__strptime_py_LocaleTime___init___L87_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt6 rt10 rt11 rt15 rt16 rt20 rt21 rt25 rt26 rt30 rt31 rt35 rt37 rt39 rt40 rt42 rt45 rt46 rt48 rt50 rt53 rt54 rt56 rt58 g1 call3 arg0 m7 .null call9 m12 .null call14 m17 .null call19 m22 .null call24 m27 .null call29 m32 .null call34 g36 call38 a41 g44 a47 a49 g52 a55 a57
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_41 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_51)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (k_12 : Val) (k_13 : Val) (k_14 : Val) (k_15 : Val) (k_16 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib__strptime_py_LocaleTime___calc_date_time_L181_code k_7 k_12 k_13 k_14 k_15 k_16)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 k_7 k_12 k_13 k_14 k_15 k_16 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib__strptime_py_LocaleTime___calc_date_time_L181_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 k_12 k_13 k_14 k_15 k_16 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt18 : Rt) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val) (res5 : Val) (g7 : Val) (a10 : Val) (g11 : Val) (a14 : Val) (sl15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib__strptime_py__strptime_time_L809_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_strptime" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteBinOp2 (rt4) 26 (call3) (Val.int 0) (res5)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "time" (g7)) →
    (ConcreteAttrRead2 (rt4) (g7) "struct_time" (a10)) →
    (ConcreteGlobalRead (rt4) f "time" (g11)) →
    (ConcreteAttrRead2 (rt4) (g11) "_STRUCT_TM_ITEMS" (a14)) →
    (ConcreteGetItem ({ rt4 with heap := (rt4).heap.push (.slice (.none) (a14) .none) }) (res5) (.ref (rt4).heap.size) (sl15)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [sl15])) ([]) ({ rt4 with heap := (rt4).heap.push (.slice (.none) (a14) .none) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt4 rt18 g1 arg0 arg1 call3 res5 g7 a10 g11 a14 sl15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hbo_7 hp_8 hlg_9 hga_10 hlg_11 hga_12 hgi_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := { rt13 with heap := (rt13).heap.push (.slice (.none) (a14) .none) }
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib__strptime_py__strptime_time_L809_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt16 rt18 g1 arg0 arg1 call3 res5 g7 a10 g11 a14 sl15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt11 : Rt) (rt15 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt27 : Rt) (rt28 : Rt) (rt32 : Rt) (rt33 : Rt) (rt35 : Rt) (rt38 : Rt) (rt40 : Rt) (rt43 : Rt) (k_1 : Val) (k_2 : Val) (arg7 : Val) (arg8 : Val) (mp3 : Val) (arg0 : Val) (a7 : Val) (g8 : Val) (call10 : Val) (g12 : Val) (call14 : Val) (fn16 : Val) (fn20 : Val) (g24 : Val) (call26 : Val) (g29 : Val) (call31 : Val) (dv34 : Val) (a37 : Val) (dv39 : Val) (a42 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib__threading_local_py__localimpl_create_dict_L42_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg7)) } = rt1) →
    (7 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg8)) } = rt2) →
    (8 < f.fast.size) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "key" (a7)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "current_thread" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "id" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call10])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { rt15 with heap := (rt15).heap.push (.tuple ([a7] : List Val).toArray) } with heap := ({ rt15 with heap := (rt15).heap.push (.tuple ([a7] : List Val).toArray) }).heap.push (.tuple ([Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn16 rt17) →
    ((setFuncAttrBody 8 (.ref ({ rt15 with heap := (rt15).heap.push (.tuple ([a7] : List Val).toArray) }).heap.size) (fn16) : RM Unit) (rt17) = .ok () rt18) →
    ((setFuncAttrBody 1 (.ref (rt15).heap.size) (fn16) : RM Unit) (rt18) = .ok () rt19) →
    (5 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ { rt19 with heap := (rt19).heap.push (.tuple ([call14] : List Val).toArray) } with heap := ({ rt19 with heap := (rt19).heap.push (.tuple ([call14] : List Val).toArray) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn20 rt21) →
    ((setFuncAttrBody 8 (.ref ({ rt19 with heap := (rt19).heap.push (.tuple ([call14] : List Val).toArray) }).heap.size) (fn20) : RM Unit) (rt21) = .ok () rt22) →
    ((setFuncAttrBody 1 (.ref (rt19).heap.size) (fn20) : RM Unit) (rt22) = .ok () rt23) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt23) f "ref" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg0, fn16])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call26) (rt27) = .ok () rt28) →
    (ConcreteGlobalRead (rt28) f "ref" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [call10, fn20])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (cellSet (Val.ref (rt1).heap.size) (call31) (rt32) = .ok () rt33) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt33) = .ok dv34 rt35) →
    ((dv34 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt35) (call10) "__dict__" (a37)) →
    (ConcreteSetItem (rt35) (rt38) (a37) (a7) (dv34)) →
    (cellGet (Val.ref (rt1).heap.size) (rt38) = .ok dv39 rt40) →
    ((dv39 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 ({ rt40 with heap := (rt40).heap.push (.tuple ([dv39, mp3] : List Val).toArray) }) (arg0) "dicts" (a42)) →
    (ConcreteSetItem ({ rt40 with heap := (rt40).heap.push (.tuple ([dv39, mp3] : List Val).toArray) }) (rt43) (a42) (call14) (.ref (rt40).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 56) f none rt = .ok (mp3) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt1 rt2 rt4 rt11 rt15 rt17 rt18 rt19 rt21 rt22 rt23 rt27 rt28 rt32 rt33 rt35 rt38 rt40 rt43 k_1 k_2 arg7 arg8 mp3 arg0 a7 g8 call10 g12 call14 fn16 fn20 g24 call26 g29 call31 dv34 a37 dv39 a42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_9 hga_10 hp_11 hlg_12 hcall_0 hp_16 hp_17 hlg_18 hcall_1 hp_22 hp_23 hp_24 hp_25 hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 hlg_32 hcall_2 hp_36 hp_37 hlg_38 hcall_3 hp_42 hp_43 hp_44 hp_45 hga_46 hsi_47 hp_48 hp_49 hga_50 hsi_51
  let rt5 := rt4
  let rt6 := rt5
  let rt9 := rt6
  let rt13 := rt11
  let rt25 := rt23
  let rt30 := rt28
  let rt36 := rt35
  let rt41 := { rt40 with heap := (rt40).heap.push (.tuple ([dv39, mp3] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib__threading_local_py__localimpl_create_dict_L42_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt6 rt9 rt11 rt13 rt15 rt17 rt18 rt19 rt21 rt22 rt23 rt25 rt27 rt28 rt30 rt32 rt33 rt35 rt36 rt38 rt40 rt41 rt43 k_1 k_2 arg7 arg8 mp3 arg0 a7 g8 call10 g12 call14 fn16 fn20 g24 call26 g29 call31 dv34 a37 dv39 a42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun e => concrete_dictFromItems_nil e _ _) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 hp_24 hp_25 hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_36 hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_42 hp_43 hp_44 hp_45 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_47) hp_48 hp_49 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_51)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt21 : Rt) (rt23 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g15 : Val) (m18 : Val) (call20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib__threading_local_py_local___delattr___L111_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "__dict__") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_patch" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "object" (g15)) →
    (ConcreteMethodRead (rt14) (g15) "__delattr__" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg0, arg1])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call20) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt21 rt23 arg1 g3 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 m18 call20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hcall_0 hp_7 hls_8 hls_9 hcall_1 hp_13 hlg_14 hgm_15 hcall_2 hp_19 hcall_3 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib__threading_local_py_local___delattr___L111_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 rt17 rt21 rt23 arg1 g3 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 m18 .null call20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt21 : Rt) (rt23 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g15 : Val) (m18 : Val) (arg2 : Val) (call20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib__threading_local_py_local___setattr___L103_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (.str "__dict__") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_patch" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "object" (g15)) →
    (ConcreteMethodRead (rt14) (g15) "__setattr__" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call20) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt21 rt23 arg1 g3 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 m18 arg2 call20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hlg_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hlg_15 hgm_16 hcall_2 hp_20 hcall_3 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib__threading_local_py_local___setattr___L103_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 rt17 rt21 rt23 arg1 g3 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 m18 .null arg2 call20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt22 : Rt) (rt30 : Rt) (rt38 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (g19 : Val) (call21 : Val) (g25 : Val) (a28 : Val) (call29 : Val) (a32 : Val) (a34 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_ForwardRef___hash___L331_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hash" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__forward_arg__" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__forward_module__" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "id" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__globals__" (a10)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a10])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "__forward_is_class__" (a14)) →
    (ConcreteGlobalRead (rt12) f "isinstance" (g15)) →
    (ConcreteAttrRead2 (rt12) (arg0) "__cell__" (a18)) →
    (ConcreteGlobalRead (rt12) f "dict" (g19)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [a18, g19])) ([]) (rt12) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) false) →
    (ConcreteGlobalRead (rt22) f "id" (g25)) →
    (ConcreteAttrRead2 (rt22) (arg0) "__cell__" (a28)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [a28])) ([]) (rt22) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteAttrRead2 ({ rt30 with heap := (rt30).heap.push (.tuple ([call29] : List Val).toArray) }) (arg0) "__owner__" (a32)) →
    (ConcreteAttrRead2 ({ rt30 with heap := (rt30).heap.push (.tuple ([call29] : List Val).toArray) }) (arg0) "__extra_names__" (a34)) →
    (ConcreteTruthy ({ rt30 with heap := (rt30).heap.push (.tuple ([call29] : List Val).toArray) }) (a34) false) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.ref ({ rt30 with heap := (rt30).heap.push (.tuple ([call29] : List Val).toArray) }).heap.size])) ([]) ({ { rt30 with heap := (rt30).heap.push (.tuple ([call29] : List Val).toArray) } with heap := ({ rt30 with heap := (rt30).heap.push (.tuple ([call29] : List Val).toArray) }).heap.push (.tuple ([a4, a6, call11, a14, .ref (rt30).heap.size, a32, .none] : List Val).toArray) }) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (call37) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt12 rt22 rt30 rt38 g1 arg0 a4 a6 g7 a10 call11 a14 g15 a18 g19 call21 g25 a28 call29 a32 a34 call37 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hlg_4 hga_5 hcall_0 hp_9 hga_10 hlg_11 hga_12 hlg_13 hcall_1 hp_17 htr_18 hlg_19 hga_20 hcall_2 hp_24 hga_25 hga_26 htr_27 hcall_3 hp_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt24 := rt22
  let rt26 := rt24
  let rt27 := rt26
  let rt31 := { rt30 with heap := (rt30).heap.push (.tuple ([call29] : List Val).toArray) }
  let rt33 := rt31
  let rt36 := rt33
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_ForwardRef___hash___L331_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt22 rt24 rt26 rt27 rt30 rt31 rt33 rt36 rt38 g1 arg0 a4 a6 g7 a10 call11 a14 g15 a18 g19 call21 g25 a28 call29 a32 a34 call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_5 : Val) (k_6 : Val) (k_7 : Val) (arg5 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_ForwardRef_evaluate_L103_code k_5 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[5]? = some arg5) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Format" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "STRING" (a4)) →
    (ConcreteCompare 88 (arg5) (a4) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__resolved_str__" (a8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (a8) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P f rt k_5 k_6 k_7 arg5 g1 a4 arg0 a8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcm_4 hga_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_ForwardRef_evaluate_L103_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 k_5 k_6 k_7 arg5 g1 a4 arg0 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py__Stringifier___getitem___L488_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "__ast_node__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py__Stringifier___getitem___L488_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (arg1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_call_annotate_function_L733_code k_2 k_3 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Format" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "VALUE_WITH_FAKE_GLOBALS" (a4)) →
    (ConcreteCompare 88 (arg1) (a4) (.bool false)) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt8 k_2 k_3 k_4 k_5 arg1 g1 a4 arg0 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_call_annotate_function_L733_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 k_2 k_3 k_4 k_5 arg1 g1 a4 arg0 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt16 : Rt) (k_11 : Val) (arg3 : Val) (arg4 : Val) (g3 : Val) (a6 : Val) (g9 : Val) (arg0 : Val) (call11 : Val) (mp15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_get_annotations_L943_code k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Format" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "VALUE" (a6)) →
    (ConcreteCompare 88 (arg4) (a6) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_dunder_annotations" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call11 : Val) ≠ Val.none) →
    (ConcreteTruthy (rt12) (call11) false) →
    (mkDict (rt12) = .ok mp15 rt16) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (mp15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt12 rt16 k_11 arg3 arg4 g3 a6 g9 arg0 call11 mp15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hlg_4 hga_5 hcm_6 hlg_7 hcall_0 hp_11 hp_12 hp_13 htr_14 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt14 := rt12
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_annotationlib_py_get_annotations_L943_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt12 rt14 rt16 rt17 k_11 arg3 arg4 g3 a6 g9 arg0 call11 mp15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) hp_15 (fun e => concrete_dictFromItems_nil e _ _)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__Section_format_help_L260_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "parent" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__Section_format_help_L260_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard181_bridge_count : Nat := 75
def shard181_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard181_bridge_thm : shard181_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-181"
    pyFile := "Lib/_pyio.py"
    pyFns := ["libBridgesExt_shard_181"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (63 ok, 12 err; 23 pure, 52 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt181.lean"
    status := .proven
    prop := ``shard181_bridge_spec
    thm := some ``shard181_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt181
