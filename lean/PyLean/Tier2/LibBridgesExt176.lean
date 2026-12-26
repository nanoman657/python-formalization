import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22bm
import PyLean.Bytecode.Wave22bn
import PyLean.Bytecode.Wave22bo
import PyLean.Bytecode.Wave22bp

/-!
PyLean.Tier2.LibBridgesExt176 — Auto-generated ConcreteBridgeExt2 Shards (Shard 176, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt176

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (arg0 : Val) (res1 : Val) (res3 : Val) (res5 : Val) (res7 : Val) (res9 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bm.w22bm_Lib_turtledemo_nim_py_computerzug_L31_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 0) (res1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 1) (res3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 12 (res1) (res3) (res5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (Val.int 2) (res7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 12 (res5) (res7) (res9)) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (res9) (Val.int 0) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "randommove" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt16 arg0 res1 res3 res5 res7 res9 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hbo_2 hbo_3 hbo_4 hbo_5 hp_6 hcm_7 hlg_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bm.w22bm_Lib_turtledemo_nim_py_computerzug_L31_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 arg0 res1 res3 res5 res7 res9 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt28 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (res11 : Val) (cmp14 : Val) (g17 : Val) (a20 : Val) (cmp22 : Val) (res23 : Val) (res25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bm.w22bm_Lib_turtledemo_nim_py_randommove_L41_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "max" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "random" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "randint" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [Val.int 0, Val.int 2])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt10) 26 (arg0) (call9) (res11)) →
    (ConcreteCompare 132 (call3) (Val.int 1) (cmp14)) →
    (ConcreteCompare 148 (res11) (cmp14) (.bool true)) →
    (ConcreteGlobalRead (rt10) f "random" (g17)) →
    (ConcreteAttrRead2 (rt10) (g17) "randint" (a20)) →
    (ConcreteCompare 132 (call3) (Val.int 1) (cmp22)) →
    (ConcreteBinOp2 (rt10) 26 (arg0) (call9) (res23)) →
    (ConcreteBinOp2 (rt10) 10 (res23) (Val.int 1) (res25)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [cmp22, res25])) ([]) (rt10) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.ref (rt28).heap.size) { { rt28 with heap := (rt28).heap.push (.tuple ([call9, call27] : List Val).toArray) } with pyRecursionRemaining := ({ rt28 with heap := (rt28).heap.push (.tuple ([call9, call27] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt4 rt10 rt28 g1 arg0 call3 g5 a8 call9 res11 cmp14 g17 a20 cmp22 res23 res25 call27 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hga_8 hcall_1 hp_12 hp_13 hbo_14 hcm_15 hcm_16 hlg_17 hga_18 hcm_19 hbo_20 hbo_21 hcall_2 hp_25 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt19 := rt18
  let rt21 := rt19
  let rt24 := rt21
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22bm.w22bm_Lib_turtledemo_nim_py_randommove_L41_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt24 rt26 rt28 g1 arg0 call3 g5 a8 call9 res11 cmp14 g17 a20 cmp22 res23 res25 call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_NimModel_notify_move_L81_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sticks" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (arg1) (res3)) →
    (ConcreteCompare 58 (res3) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt arg0 a2 arg1 res3 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hbo_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_NimModel_notify_move_L81_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 arg1 res3 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_NimView_clear_L177_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "game" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "state" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Nim" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "OVER" (a8)) →
    (ConcreteCompare 88 (a4) (a8) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P f rt arg0 a2 a4 g5 a8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hlg_3 hga_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_NimView_clear_L177_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt9 arg0 a2 a4 g5 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_NimView_notify_over_L170_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "game" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "model" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "winner" (a6)) →
    (ConcreteCompare 88 (a6) (Val.int 0) (.bool false)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str "To play again press space bar. To leave press ESC.", .str "Sorry, the computer is the winner."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt13 arg0 a2 a4 a6 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hga_3 hcm_4 hp_5 hgm_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_NimView_notify_over_L170_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt13 arg0 a2 a4 a6 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_Stick_makemove_L108_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "game" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "state" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Nim" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "RUNNING" (a8)) →
    (ConcreteCompare 119 (a4) (a8) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P f rt arg0 a2 a4 g5 a8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hlg_3 hga_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_nim_py_Stick_makemove_L108_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt9 arg0 a2 a4 g5 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt20 : Rt) (rt29 : Rt) (rt36 : Rt) (rt37 : Rt) (rt46 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (m9 : Val) (call11 : Val) (a14 : Val) (res15 : Val) (res17 : Val) (call19 : Val) (a22 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (m33 : Val) (call35 : Val) (a39 : Val) (a41 : Val) (res42 : Val) (res44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_planet_and_moon_py_Star_step_L57_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "gravSys" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "dt" (a4)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "setpos" (m6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "v" (a14)) →
    (ConcreteBinOp2 (rt12) 5 (a4) (a14) (res15)) →
    (ConcreteBinOp2 (rt12) 0 (call11) (res15) (res17)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [res17])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrRead2 (rt20) (arg0) "gravSys" (a22)) →
    (ConcreteAttrRead2 (rt20) (a22) "planets" (a24)) →
    (ConcreteMethodRead (rt20) (a24) "index" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [arg0])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteCompare 119 (call28) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt29) (arg0) "acc" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt29) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteAttrWrite (rt36) (rt37) (arg0) "a" (call35)) →
    (ConcreteAttrRead2 (rt37) (arg0) "v" (a39)) →
    (ConcreteAttrRead2 (rt37) (arg0) "a" (a41)) →
    (ConcreteBinOp2 (rt37) 5 (a4) (a41) (res42)) →
    (ConcreteBinOp2 (rt37) 0 (a39) (res42) (res44)) →
    (ConcreteAttrWrite (rt37) (rt46) (arg0) "v" (res44)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt12 rt20 rt29 rt36 rt37 rt46 arg0 a2 a4 m6 m9 call11 a14 res15 res17 call19 a22 a24 m26 call28 m33 call35 a39 a41 res42 res44 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hgm_4 hgm_5 hcall_0 hp_9 hga_10 hbo_11 hbo_12 hcall_1 hp_16 hga_17 hga_18 hgm_19 hcall_2 hp_23 hcm_24 hgm_25 hcall_3 hp_29 hsa_30 hga_31 hga_32 hbo_33 hbo_34 hsa_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt21 := rt20
  let rt23 := rt21
  let rt25 := rt23
  let rt30 := rt29
  let rt32 := rt30
  let rt38 := rt37
  let rt40 := rt38
  let rt43 := rt40
  let rt45 := rt43
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_planet_and_moon_py_Star_step_L57_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt12 rt13 rt16 rt18 rt20 rt21 rt23 rt25 rt29 rt30 rt32 rt36 rt37 rt38 rt40 rt43 rt45 rt46 arg0 a2 a4 m6 .null m9 .null call11 a14 res15 res17 call19 a22 a24 m26 .null call28 m33 .null call35 a39 a41 res42 res44
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_sorting_animate_py_qsort_L108_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 18 (arg1) (arg2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_turtledemo_sorting_animate_py_qsort_L108_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt11 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (arg0 : Val) (fmt3 : Val) (callkw6 : Val) (g8 : Val) (call10 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_ClassVar_L716_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_type_check" (g1)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (kwNames (k_2) (rt4) = .ok kw5 (rt4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .str (String.join (([fmt3, Val.str " accepts only single type."] : List Val).map fun | Val.str sv => sv | _ => "")), .bool true])) (kw5) (rt4) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_GenericAlias" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg0, .ref (rt7).heap.size])) ([]) ({ rt7 with heap := (rt7).heap.push (.tuple ([callkw6] : List Val).toArray) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt4 rt7 rt11 k_2 g1 arg1 arg0 fmt3 callkw6 g8 call10 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hfm_4 hp_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_ClassVar_L716_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt7 rt9 rt11 k_2 g1 arg1 arg0 fmt3 callkw6 g8 call10 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt9 : Rt) (rt14 : Rt) (rt16 : Rt) (rt17 : Rt) (rt21 : Rt) (rt22 : Rt) (rt25 : Rt) (rt27 : Rt) (rt31 : Rt) (k_2 : Val) (k_5 : Val) (k_6 : Val) (arg2 : Val) (arg1 : Val) (g4 : Val) (g6 : Val) (call8 : Val) (res12 : Val) (fn15 : Val) (sl18 : Val) (call20 : Val) (res23 : Val) (intr26 : Val) (g28 : Val) (arg0 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Concatenate_L821_code k_2 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (arg1) (k_6) (.bool false)) →
    (ConcreteGlobalRead (rt1) f "isinstance" (g4)) →
    (ConcreteGlobalRead (rt1) f "tuple" (g6)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg1, g6])) ([]) (rt1) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (ConcreteBinOp2 (rt9) 26 (arg1) (.int (-1)) (res12)) →
    (((((if pyIs (rt9) (res12) (k_2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.str "Concatenate[arg, ...]: each arg must be a type.") (rt9) = .ok () rt14) →
    ((makeFuncBody P f.globals f.builtins (k_5) : RM Val) ({ { rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn15 rt16) →
    ((setFuncAttrBody 8 (.ref ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.size) (fn15) : RM Unit) (rt16) = .ok () rt17) →
    (ConcreteGetItem ({ rt17 with heap := (rt17).heap.push (.slice (.none) (.int (-1)) .none) }) (arg1) (.ref (rt17).heap.size) (sl18)) →
    (ConcreteExtCall2 ext (fn15) ((withSelf (sl18) [])) ([]) ({ rt17 with heap := (rt17).heap.push (.slice (.none) (.int (-1)) .none) }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtListExtend ext (.ref (rt14).heap.size) (call20) (rt21) (rt22)) →
    (ConcreteBinOp2 (rt22) 26 (arg1) (.int (-1)) (res23)) →
    ((listAppend (.ref (rt14).heap.size) (res23) : RM Unit) (rt22) = .ok () rt25) →
    (∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr (6) (.ref (rt14).heap.size) (rt25) (rt27) (intr26)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "_ConcatenateGenericAlias" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [arg0, intr26])) ([]) (rt27) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt1 rt9 rt14 rt16 rt17 rt21 rt22 rt25 rt27 rt31 k_2 k_5 k_6 arg2 arg1 g4 g6 call8 res12 fn15 sl18 call20 res23 intr26 g28 arg0 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hcm_5 hlg_6 hlg_7 hcall_0 hp_11 htr_12 hbo_13 hp_14 hp_15 hp_16 hp_17 hgi_18 hcall_1 hp_22 hle_23 hbo_24 hp_25 hin_26 hp_27 hlg_28 hcall_2 hp_32
  let rt2 := rt1
  let rt5 := rt2
  let rt7 := rt5
  let rt11 := rt9
  let rt13 := rt11
  let rt19 := { rt17 with heap := (rt17).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt24 := rt22
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Concatenate_L821_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt5 rt7 rt9 rt11 rt13 rt14 rt16 rt17 rt19 rt21 rt22 rt24 rt25 rt27 rt29 rt31 k_2 k_5 k_6 arg2 arg1 g4 g6 call8 res12 fn15 sl18 call20 res23 intr26 g28 arg0 call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) hp_25 (fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx (hin_26 fr)) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt11 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (arg0 : Val) (fmt3 : Val) (callkw6 : Val) (g8 : Val) (call10 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Final_L738_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_type_check" (g1)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (kwNames (k_2) (rt4) = .ok kw5 (rt4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .str (String.join (([fmt3, Val.str " accepts only single type."] : List Val).map fun | Val.str sv => sv | _ => "")), .bool true])) (kw5) (rt4) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_GenericAlias" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg0, .ref (rt7).heap.size])) ([]) ({ rt7 with heap := (rt7).heap.push (.tuple ([callkw6] : List Val).toArray) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt4 rt7 rt11 k_2 g1 arg1 arg0 fmt3 callkw6 g8 call10 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hfm_4 hp_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Final_L738_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt7 rt9 rt11 k_2 g1 arg1 arg0 fmt3 callkw6 g8 call10 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Literal_L767_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_flatten_literal_params" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Literal_L767_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (arg1 : Val) (arg0 : Val) (fmt3 : Val) (call5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Optional_L760_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_type_check" (g1)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .str (String.join (([fmt3, Val.str " requires a single type."] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "Union" (g7)) →
    (ConcreteGlobalRead (rt6) f "type" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [.none])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp2 ({ rt12 with heap := (rt12).heap.push (.tuple ([call5, call11] : List Val).toArray) }) 26 (g7) (.ref (rt12).heap.size) (res13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (res13) { { rt12 with heap := (rt12).heap.push (.tuple ([call5, call11] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([call5, call11] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt4 rt6 rt12 g1 arg1 arg0 fmt3 call5 g7 g9 call11 res13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hfm_4 hcall_0 hp_8 hp_9 hlg_10 hlg_11 hcall_1 hp_15 hbo_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := { rt12 with heap := (rt12).heap.push (.tuple ([call5, call11] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_Optional_L760_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 g1 arg1 arg0 fmt3 call5 g7 g9 call11 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__BaseGenericAlias___mro_entries___L1290_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "__origin__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__BaseGenericAlias___mro_entries___L1290_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__BaseGenericAlias___setattr___L1332_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "_is_dunder" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__BaseGenericAlias___setattr___L1332_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (res11 : Val) (call13 : Val) (g17 : Val) (a20 : Val) (g21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__CallableGenericAlias___reduce___L1661_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__args__" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 88 (call5) (Val.int 2) (.bool true)) →
    (ConcreteGlobalRead (rt6) f "_is_param_expr" (g9)) →
    (ConcreteBinOp2 (rt6) 26 (a2) (Val.int 0) (res11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [res11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteGlobalRead (rt14) f "operator" (g17)) →
    (ConcreteAttrRead2 (rt14) (g17) "getitem" (a20)) →
    (ConcreteGlobalRead (rt14) f "Callable" (g21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.ref ({ rt14 with heap := (rt14).heap.push (.tuple ([g21, a2] : List Val).toArray) }).heap.size) { { { rt14 with heap := (rt14).heap.push (.tuple ([g21, a2] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.tuple ([g21, a2] : List Val).toArray) }).heap.push (.tuple ([a20, .ref (rt14).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt14 with heap := (rt14).heap.push (.tuple ([g21, a2] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.tuple ([g21, a2] : List Val).toArray) }).heap.push (.tuple ([a20, .ref (rt14).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt6 rt14 arg0 a2 g3 call5 g9 res11 call13 g17 a20 g21 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hcall_0 hp_7 hcm_8 hlg_9 hbo_10 hcall_1 hp_14 htr_15 hlg_16 hga_17 hlg_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  let rt10 := rt7
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt22 := rt19
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__CallableGenericAlias___reduce___L1661_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt12 rt14 rt16 rt18 rt19 rt22 arg0 a2 g3 call5 g9 res11 call13 g17 a20 g21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__CallableGenericAlias___repr___L1652_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_name" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt4 cf2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__CallableGenericAlias___repr___L1652_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___getitem___L1421_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "__origin__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___getitem___L1421_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (k_1 : Val) (k_2 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___init___L1391_code k_0 k_1 k_2)) →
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
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt4 k_0 k_1 k_2 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___init___L1391_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 k_1 k_2 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (k_1 : Val) (cf2 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (g7 : Val) (call9 : Val) (a14 : Val) (a18 : Val) (g19 : Val) (a22 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___mro_entries___L1568_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__origin__" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_SpecialForm" (g7)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "_name" (a14)) →
    (ConcreteTruthy (rt10) (a14) false) →
    (ConcreteAttrRead2 (rt10) (arg0) "__origin__" (a18)) →
    (ConcreteGlobalRead (rt10) f "Generic" (g19)) →
    (((((if pyIs (rt10) (a18) (g19) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrRead2 (rt10) (arg0) "__origin__" (a22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.ref (rt10).heap.size) { { rt10 with heap := (rt10).heap.push (.tuple ([a22] : List Val).toArray) } with pyRecursionRemaining := ({ rt10 with heap := (rt10).heap.push (.tuple ([a22] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt10 k_1 cf2 g3 arg0 a6 g7 call9 a14 a18 g19 a22 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hlg_6 hcall_0 hp_10 htr_11 hga_12 htr_13 hga_14 hlg_15 hp_16 hga_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___mro_entries___L1568_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 k_1 cf2 g3 arg0 a6 g7 call9 a14 a18 g19 a22 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g19 : Val) (a22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___reduce___L1558_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__origin__" (a6)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__args__" (a10)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a10])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "len" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call11])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteCompare 88 (call15) (Val.int 1) (.bool false)) →
    (ConcreteGlobalRead (rt16) f "operator" (g19)) →
    (ConcreteAttrRead2 (rt16) (g19) "getitem" (a22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.ref ({ rt16 with heap := (rt16).heap.push (.tuple ([a6, call11] : List Val).toArray) }).heap.size) { { { rt16 with heap := (rt16).heap.push (.tuple ([a6, call11] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.tuple ([a6, call11] : List Val).toArray) }).heap.push (.tuple ([a22, .ref (rt16).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt16 with heap := (rt16).heap.push (.tuple ([a6, call11] : List Val).toArray) } with heap := ({ rt16 with heap := (rt16).heap.push (.tuple ([a6, call11] : List Val).toArray) }).heap.push (.tuple ([a22, .ref (rt16).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt12 rt16 arg0 a2 a6 g7 a10 call11 g13 call15 g19 a22 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hp_4 hlg_5 hga_6 hcall_0 hp_10 hp_11 hlg_12 hcall_1 hp_16 hcm_17 hlg_18 hga_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt14 := rt12
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias___reduce___L1558_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt14 rt16 rt17 rt20 rt21 arg0 a2 a6 g7 a10 call11 g13 call15 g19 a22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias__determine_new_args_L1452_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "__parameters__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__GenericAlias__determine_new_args_L1452_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_1 : Val) (arg4 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__SpecialGenericAlias___getitem___L1604_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "isinstance" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt1 rt3 k_1 arg4 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__SpecialGenericAlias___getitem___L1604_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg4 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (arg4 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__SpecialGenericAlias___init___L1592_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    ((arg4 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 19 } (ev3) (rt4))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt4 k_1 cf2 arg4 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlge_5
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__SpecialGenericAlias___init___L1592_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 arg4 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_5)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g9 : Val) (arg1 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__check_generic_specialization_L325_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__parameters__" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 119 (call11) (call5) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt6 rt12 k_2 g1 arg0 a4 call5 g9 arg1 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 htr_9 hlg_10 hcall_1 hp_14 hp_15 hcm_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__check_generic_specialization_L325_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt13 k_2 g1 arg0 a4 call5 g9 arg1 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt16 : Rt) (rt20 : Rt) (rt26 : Rt) (rt28 : Rt) (rt30 : Rt) (rt32 : Rt) (rt34 : Rt) (rt36 : Rt) (rt39 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (g9 : Val) (arg0 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (dv19 : Val) (g23 : Val) (dv25 : Val) (dv27 : Val) (dv29 : Val) (dv31 : Val) (dv33 : Val) (dv35 : Val) (callkw38 : Val) (kw37 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__eval_type_L450_code k_3 k_4 k_5)) →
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
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg3)) } = rt3) →
    (3 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg4)) } = rt4) →
    (4 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg5)) } = rt5) →
    (5 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg6)) } = rt6) →
    (6 < f.fast.size) →
    ({ (rt6) with heap := (rt6).heap.push (.cell (arg7)) } = rt7) →
    (7 < f.fast.size) →
    ({ (rt7) with heap := (rt7).heap.push (.cell (arg8)) } = rt8) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt8) f "annotationlib" (g11)) →
    (ConcreteAttrRead2 (rt8) (g11) "ForwardRef" (a14)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, a14])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    (cellGet (Val.ref (rt7).heap.size) (rt16) = .ok dv19 rt20) →
    ((dv19 : Val) ≠ Val.null) →
    (ConcreteTruthy (rt20) (dv19) false) →
    (ConcreteGlobalRead (rt20) f "evaluate_forward_ref" (g23)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt20) = .ok dv25 rt26) →
    ((dv25 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt1).heap.size) (rt26) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt2).heap.size) (rt28) = .ok dv29 rt30) →
    ((dv29 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt5).heap.size) (rt30) = .ok dv31 rt32) →
    ((dv31 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt3).heap.size) (rt32) = .ok dv33 rt34) →
    ((dv33 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt4).heap.size) (rt34) = .ok dv35 rt36) →
    ((dv35 : Val) ≠ Val.null) →
    (kwNames (k_3) (rt36) = .ok kw37 (rt36)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg0, dv25, dv27, dv29, dv31, dv33, dv35])) (kw37) (rt36) (rt39) (callkw38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (callkw38) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt16 rt20 rt26 rt28 rt30 rt32 rt34 rt36 rt39 k_3 k_4 k_5 arg1 arg2 arg3 arg4 arg5 arg6 arg7 arg8 g9 arg0 g11 a14 call15 dv19 g23 dv25 dv27 dv29 dv31 dv33 dv35 callkw38 kw37 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hlg_25 hlg_26 hga_27 hcall_0 hp_31 htr_32 hp_33 hp_34 htr_35 hlg_36 hp_37 hp_38 hp_39 hp_40 hp_41 hp_42 hp_43 hp_44 hp_45 hp_46 hp_47 hp_48 hp_49 hcall_1 hp_53
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt18 := rt16
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__eval_type_L450_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt39 k_3 k_4 k_5 arg1 arg2 arg3 arg4 arg5 arg6 arg7 arg8 g9 arg0 g11 a14 call15 dv19 g23 dv25 dv27 dv29 dv31 dv33 dv35 callkw38 kw37
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) hp_33 hp_34 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) hp_37 hp_38 hp_39 hp_40 hp_41 hp_42 hp_43 hp_44 hp_45 hp_46 hp_47 hp_48 hp_49 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_53

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__generic_class_getitem_L1158_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 k_1 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__generic_class_getitem_L1158_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_3 : Val) (k_6 : Val) (k_7 : Val) (arg11 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__generic_init_subclass_L1218_code k_3 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[11]? = some arg11) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg11)) } = rt1) →
    (11 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "super" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt1 rt3 k_3 k_6 k_7 arg11 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__generic_init_subclass_L1218_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_3 k_6 k_7 arg11 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt17 : Rt) (rt23 : Rt) (rt33 : Rt) (arg1 : Val) (a2 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (g8 : Val) (arg2 : Val) (call10 : Val) (g14 : Val) (call16 : Val) (g20 : Val) (call22 : Val) (g26 : Val) (res28 : Val) (g30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__paramspec_prepare_subst_L1140_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "__parameters__" (a2)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "index" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "len" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg2])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteCompare 88 (call6) (call10) (.bool false)) →
    (ConcreteGlobalRead (rt11) f "len" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [arg2])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteCompare 188 (call6) (call16) (.bool false)) →
    (ConcreteGlobalRead (rt17) f "len" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [a2])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteCompare 88 (call22) (Val.int 1) (.bool false)) →
    (ConcreteGlobalRead (rt23) f "isinstance" (g26)) →
    (ConcreteBinOp2 (rt23) 26 (arg2) (call6) (res28)) →
    (ConcreteGlobalRead (rt23) f "list" (g30)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [res28, g30])) ([]) (rt23) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteTruthy (rt33) (call32) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (arg2) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt7 rt11 rt17 rt23 rt33 arg1 a2 m4 arg0 call6 g8 arg2 call10 g14 call16 g20 call22 g26 res28 g30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15 hcm_16 hlg_17 hcall_2 hp_21 hcm_22 hlg_23 hcall_3 hp_27 hcm_28 hlg_29 hbo_30 hlg_31 hcall_4 hp_35 htr_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt12 := rt11
  let rt15 := rt12
  let rt18 := rt17
  let rt21 := rt18
  let rt24 := rt23
  let rt27 := rt24
  let rt29 := rt27
  let rt31 := rt29
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__paramspec_prepare_subst_L1140_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 rt12 rt15 rt17 rt18 rt21 rt23 rt24 rt27 rt29 rt31 rt33 rt35 arg1 a2 m4 .null arg0 call6 g8 arg2 call10 g14 call16 g20 call22 g26 res28 g30 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt17 : Rt) (k_1 : Val) (g1 : Val) (g3 : Val) (arg4 : Val) (g7 : Val) (arg0 : Val) (arg3 : Val) (arg5 : Val) (callkw10 : Val) (g12 : Val) (g14 : Val) (call16 : Val) (g20 : Val) (g22 : Val) (g24 : Val) (g26 : Val) (g28 : Val) (g30 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__type_check_L177_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Generic" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Protocol" (g3)) →
    (6 < f.fast.size) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3] : List Val).toArray) }) (arg4) true) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3] : List Val).toArray) }) f "_type_convert" (g7)) →
    (kwNames (k_1) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3] : List Val).toArray) }) = .ok kw9 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, arg3, arg4, arg5])) (kw9) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, g3] : List Val).toArray) }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "isinstance" (g12)) →
    (ConcreteGlobalRead (rt11) f "_GenericAlias" (g14)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [callkw10, g14])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) false) →
    (ConcreteGlobalRead (rt17) f "Any" (g20)) →
    (ConcreteGlobalRead (rt17) f "LiteralString" (g22)) →
    (ConcreteGlobalRead (rt17) f "NoReturn" (g24)) →
    (ConcreteGlobalRead (rt17) f "Never" (g26)) →
    (ConcreteGlobalRead (rt17) f "Self" (g28)) →
    (ConcreteGlobalRead (rt17) f "TypeAlias" (g30)) →
    (ConcreteContains ({ rt17 with heap := (rt17).heap.push (.tuple ([g20, g22, g24, g26, g28, g30] : List Val).toArray) }) (.ref (rt17).heap.size) (callkw10) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (callkw10) { { rt17 with heap := (rt17).heap.push (.tuple ([g20, g22, g24, g26, g28, g30] : List Val).toArray) } with pyRecursionRemaining := ({ rt17 with heap := (rt17).heap.push (.tuple ([g20, g22, g24, g26, g28, g30] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt11 rt17 k_1 g1 g3 arg4 g7 arg0 arg3 arg5 callkw10 g12 g14 call16 g20 g22 g24 g26 g28 g30 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hp_6 htr_7 hlg_8 hp_9 hcall_0 hp_13 hp_14 hlg_15 hlg_16 hcall_1 hp_20 htr_21 hlg_22 hlg_23 hlg_24 hlg_25 hlg_26 hlg_27 hct_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := { rt4 with heap := (rt4).heap.push (.tuple ([g1, g3] : List Val).toArray) }
  let rt8 := rt6
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  let rt29 := rt27
  let rt31 := rt29
  let rt33 := { rt31 with heap := (rt31).heap.push (.tuple ([g20, g22, g24, g26, g28, g30] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__type_check_L177_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 k_1 g1 g3 arg4 g7 arg0 arg3 arg5 callkw10 g12 g14 call16 g20 g22 g24 g26 g28 g30 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_28)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__typevartuple_prepare_subst_L1090_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "__parameters__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 k_3 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py__typevartuple_prepare_subst_L1090_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg5 : Val) (g1 : Val) (a4 : Val) (a6 : Val) (arg0 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_evaluate_forward_ref_L1008_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[5]? = some arg5) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "annotationlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Format" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "STRING" (a6)) →
    (ConcreteCompare 88 (arg5) (a6) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__resolved_str__" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (a10) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt k_1 k_2 k_3 arg5 g1 a4 a6 arg0 a10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hcm_5 hga_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bn.w22bn_Lib_typing_py_evaluate_forward_ref_L1008_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 rt9 k_1 k_2 k_3 arg5 g1 a4 a6 arg0 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt21 : Rt) (rt27 : Rt) (rt31 : Rt) (k_4 : Val) (k_5 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (g7 : Val) (res9 : Val) (call11 : Val) (g15 : Val) (res17 : Val) (callkw20 : Val) (g22 : Val) (res24 : Val) (call26 : Val) (g28 : Val) (call30 : Val) (kw19 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Annotated_L2264_code k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (call3) (Val.int 2) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "_is_unpacked_typevartuple" (g7)) →
    (ConcreteBinOp2 (rt4) 26 (arg1) (Val.int 0) (res9)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [res9])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) false) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "_type_check" (g15)) →
    (ConcreteBinOp2 (rt12) 26 (arg1) (Val.int 0) (res17)) →
    (kwNames (k_4) (rt12) = .ok kw19 (rt12)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [res17, .str "Annotated[t, ...]: t must be a type.", .bool true])) (kw19) (rt12) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "tuple" (g22)) →
    (ConcreteBinOp2 (rt21) 26 (arg1) (k_5) (res24)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [res24])) ([]) (rt21) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "_AnnotatedAlias" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [callkw20, call26])) ([]) (rt27) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt4 rt12 rt21 rt27 rt31 k_4 k_5 g1 arg1 call3 g7 res9 call11 g15 res17 callkw20 g22 res24 call26 g28 call30 kw19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hcm_6 hlg_7 hbo_8 hcall_1 hp_12 htr_13 hp_14 hlg_15 hbo_16 hp_17 hcall_2 hp_21 hp_22 hlg_23 hbo_24 hcall_3 hp_28 hp_29 hlg_30 hcall_4 hp_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt23 := rt21
  let rt25 := rt23
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Annotated_L2264_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt18 rt21 rt23 rt25 rt27 rt29 rt31 k_4 k_5 g1 arg1 call3 g7 res9 call11 g15 res17 callkw20 g22 res24 call26 g28 call30 kw19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_3 : Val) (k_6 : Val) (k_7 : Val) (k_14 : Val) (arg18 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_NamedTupleMeta___new___L3040_code k_3 k_6 k_7 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[18]? = some arg18) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg18)) } = rt1) →
    (18 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "_NamedTuple" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt1 rt3 k_3 k_6 k_7 k_14 arg18 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_NamedTupleMeta___new___L3040_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_3 k_6 k_7 k_14 arg18 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt5 : Rt) (rt9 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_NewType___init___L3500_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "__qualname__" (arg1)) →
    (ConcreteContains (rt1) (arg1) (.str ".") false) →
    (ConcreteAttrWrite (rt1) (rt4) (arg0) "__name__" (arg1)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "__supertype__" (arg2)) →
    (ConcreteGlobalRead (rt5) f "_caller" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 119 (call8) (.str "typing") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt1 rt4 rt5 rt9 arg1 arg0 arg2 g6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hct_4 hsa_5 hsa_6 hlg_7 hcall_0 hp_11 hp_12 hcm_13
  let rt3 := rt1
  let rt7 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_NewType___init___L3500_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt5 rt7 rt9 rt10 arg1 arg0 arg2 g6 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_0 : Val) (arg3 : Val) (arg0 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_NewType___mro_entries___L3510_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    (ConcreteAttrErr (rt1) (rt3) (arg0) "__name__" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 4 } (ev2) (rt3))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt1 rt3 k_0 arg3 arg0 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_NewType___mro_entries___L3510_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_0 arg3 arg0 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Protocol___init_subclass___L2189_code k_1)) →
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
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Protocol___init_subclass___L2189_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (g1 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (fmt5 : Val) (call7 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_ReadOnly_L3457_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_type_check" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a4)) →
    (∀ sv, (a4 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a4) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (fmt5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .str (String.join (([fmt5, Val.str " accepts only a single type."] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "_GenericAlias" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, .ref (rt8).heap.size])) ([]) ({ rt8 with heap := (rt8).heap.push (.tuple ([call7] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt6 rt8 rt12 g1 arg1 arg0 a4 fmt5 call7 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hp_4 hfm_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_ReadOnly_L3457_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 g1 arg1 arg0 a4 fmt5 call7 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (g1 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (fmt5 : Val) (call7 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Required_L3414_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_type_check" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a4)) →
    (∀ sv, (a4 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a4) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (fmt5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .str (String.join (([fmt5, Val.str " accepts only a single type."] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "_GenericAlias" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, .ref (rt8).heap.size])) ([]) ({ rt8 with heap := (rt8).heap.push (.tuple ([call7] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 rt8 rt12 g1 arg1 arg0 a4 fmt5 call7 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hp_4 hfm_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Required_L3414_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 g1 arg1 arg0 a4 fmt5 call7 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt11 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (arg0 : Val) (fmt3 : Val) (call5 : Val) (g7 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Unpack_L1777_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_type_check" (g1)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .str (String.join (([fmt3, Val.str " accepts only single type."] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_UnpackGenericAlias" (g7)) →
    (kwNames (k_2) ({ rt6 with heap := (rt6).heap.push (.tuple ([call5] : List Val).toArray) }) = .ok kw9 ({ rt6 with heap := (rt6).heap.push (.tuple ([call5] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, .ref (rt6).heap.size])) (kw9) ({ rt6 with heap := (rt6).heap.push (.tuple ([call5] : List Val).toArray) }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt4 rt6 rt11 k_2 g1 arg1 arg0 fmt3 call5 g7 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hfm_4 hcall_0 hp_8 hp_9 hlg_10 hp_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py_Unpack_L1777_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt11 k_2 g1 arg1 arg0 fmt3 call5 g7 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__AnnotatedAlias___init___L2221_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "isinstance" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__AnnotatedAlias___init___L2221_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt14 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (res7 : Val) (g9 : Val) (arg0 : Val) (a12 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__AnnotatedAlias_copy_with_L2228_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 88 (call3) (Val.int 1) (.bool true)) →
    (ConcreteBinOp2 (rt4) 26 (arg1) (Val.int 0) (res7)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_AnnotatedAlias" (g9)) →
    (ConcreteAttrRead2 (rt4) (arg0) "__metadata__" (a12)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [res7, a12])) ([]) (rt4) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt4 rt14 g1 arg1 call3 res7 g9 arg0 a12 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcm_7 hbo_8 hp_9 hlg_10 hga_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__AnnotatedAlias_copy_with_L2228_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 rt14 g1 arg1 call3 res7 g9 arg0 a12 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__CallableType___getitem___L1673_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__CallableType___getitem___L1673_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt17 : Rt) (rt20 : Rt) (rt22 : Rt) (cf2 : Val) (g3 : Val) (arg1 : Val) (res5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (sl15 : Val) (res18 : Val) (intr21 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__ConcatenateGenericAlias_copy_with_L1768_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (.int (-1)) (res5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g9)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [res5, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g7, g9] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteGetItem ({ { rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }).heap.push (.slice (.none) (.int (-1)) .none) }) (arg1) (.ref ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }).heap.size) (sl15)) →
    (ConcreteExtListExtend ext (.ref (rt12).heap.size) (sl15) ({ { rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }).heap.push (.slice (.none) (.int (-1)) .none) }) (rt17)) →
    (ConcreteBinOp2 (rt17) 26 (arg1) (.int (-1)) (res18)) →
    (ConcreteExtListExtend ext (.ref (rt12).heap.size) (res18) (rt17) (rt20)) →
    (∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr (6) (.ref (rt12).heap.size) (rt20) (rt22) (intr21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (intr21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt12 rt17 rt20 rt22 cf2 g3 arg1 res5 g7 g9 call11 sl15 res18 intr21 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hbo_5 hlg_6 hlg_7 hcall_0 hp_11 htr_12 hgi_13 hle_14 hbo_15 hle_16 hin_17
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := { { rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__ConcatenateGenericAlias_copy_with_L1768_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt20 rt22 cf2 g3 arg1 res5 g7 g9 call11 sl15 res18 intr21 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_13) (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_16) (fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx (hin_17 fr))

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_1 : Val) (k_3 : Val) (k_5 : Val) (arg2 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__TupleType___getitem___L1703_code k_1 k_3 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "isinstance" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt1 rt3 k_1 k_3 k_5 arg2 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__TupleType___getitem___L1703_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 k_3 k_5 arg2 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (g13 : Val) (a16 : Val) (res17 : Val) (g19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__UnpackGenericAlias___typing_is_unpacked_typevartuple___L1850_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__origin__" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Unpack" (g3)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (g3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__args__" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 88 (call9) (Val.int 1) (.bool true)) →
    (ConcreteGlobalRead (rt10) f "isinstance" (g13)) →
    (ConcreteAttrRead2 (rt10) (arg0) "__args__" (a16)) →
    (ConcreteBinOp2 (rt10) 26 (a16) (Val.int 0) (res17)) →
    (ConcreteGlobalRead (rt10) f "TypeVarTuple" (g19)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [res17, g19])) ([]) (rt10) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt10 rt22 arg0 a2 g3 g5 a8 call9 g13 a16 res17 g19 call21 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hcm_10 hlg_11 hga_12 hbo_13 hlg_14 hcall_1 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__UnpackGenericAlias___typing_is_unpacked_typevartuple___L1850_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt11 rt14 rt15 rt18 rt20 rt22 arg0 a2 g3 g5 a8 call9 g13 a16 res17 g19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__UnpackGenericAlias___typing_unpacked_tuple_args___L1839_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "__origin__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__UnpackGenericAlias___typing_unpacked_tuple_args___L1839_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt11 : Rt) (k_3 : Val) (k_6 : Val) (k_10 : Val) (k_11 : Val) (k_13 : Val) (k_15 : Val) (k_16 : Val) (k_19 : Val) (k_20 : Val) (k_21 : Val) (arg0 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py___getattr___L3880_code k_3 k_6 k_10 k_11 k_13 k_15 k_16 k_19 k_20 k_21)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "ForwardRef") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "annotationlib" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "ForwardRef" (a6)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "globals" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteSetItem (rt10) (rt11) (call9) (arg0) (a6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (a6) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt10 rt11 k_3 k_6 k_10 k_11 k_13 k_15 k_16 k_19 k_20 k_21 arg0 g3 a6 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hlg_2 hga_3 hp_4 hlg_5 hcall_0 hp_9 hsi_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py___getattr___L3880_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt11 k_3 k_6 k_10 k_11 k_13 k_15 k_16 k_19 k_20 k_21 arg0 g3 a6 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_10)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__get_protocol_attrs_L1879_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 k_1 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__get_protocol_attrs_L1879_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_2 : Val) (arg0 : Val) (arg4 : Val) (dv3 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__make_eager_annotate_L3016_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteAttrErr (rt4) (rt6) (dv3) "items" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 5 } (ev5) (rt6))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt1 rt2 rt4 rt6 k_2 arg0 arg4 dv3 ev5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hgae_8
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_typing_py__make_eager_annotate_L3016_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 k_2 arg0 arg4 dv3 ev5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_8)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt7 : Rt) (k_1 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (g8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest___init___py___getattr___L75_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "IsolatedAsyncioTestCase") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "async_case" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "IsolatedAsyncioTestCase" (rt4) (rt6) (impv5)) →
    ((dictSetStr f.globals "IsolatedAsyncioTestCase" (impv5) : RM Unit) (rt6) = .ok () rt7) →
    (ConcreteGlobalRead (rt7) f "IsolatedAsyncioTestCase" (g8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (g8) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt4 rt6 rt7 k_1 arg0 mod3 impv5 g8 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hlg_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest___init___py___getattr___L75_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 k_1 arg0 mod3 impv5 g8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase__baseAssertEqual_L937_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase__baseAssertEqual_L937_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertAlmostEqual_L960_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertAlmostEqual_L960_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt14 : Rt) (rt20 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg2 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertCountEqual_L1250_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "list" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg2])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "collections" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "Counter" (a12)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [call3])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "collections" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "Counter" (a18)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [call7])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call13) (call19) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt4 rt8 rt14 rt20 g1 arg1 call3 g5 arg2 call7 g9 a12 call13 g15 a18 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hlg_7 hcall_1 hp_11 hp_12 hp_13 hlg_14 hga_15 hcall_2 hp_19 hp_20 hlg_21 hga_22 hcall_3 hp_26 hp_27 hcm_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertCountEqual_L1250_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt17 rt20 rt21 g1 arg1 call3 g5 arg2 call7 g9 a12 call13 g15 a18 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (g4 : Val) (call6 : Val) (m9 : Val) (arg2 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertDictEqual_L1238_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "assertIsInstance" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, g4, .str "First argument is not a dictionary"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "assertIsInstance" (m9)) →
    (ConcreteGlobalRead (rt7) f "dict" (g11)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg2, g11, .str "Second argument is not a dictionary"])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteCompare 119 (arg1) (arg2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt7 rt14 arg0 m2 arg1 g4 call6 m9 arg2 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hlg_4 hcall_0 hp_8 hgm_9 hlg_10 hcall_1 hp_14 hcm_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt8 := rt7
  let rt12 := rt8
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertDictEqual_L1238_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt14 rt15 arg0 m2 .null arg1 g4 call6 m9 .null arg2 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertGreaterEqual_L1335_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 188 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertGreaterEqual_L1335_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertGreater_L1329_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 148 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertGreater_L1329_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertLessEqual_L1323_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 58 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertLessEqual_L1323_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertLess_L1317_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 18 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertLess_L1317_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (k_4 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (g4 : Val) (call6 : Val) (m9 : Val) (arg2 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertMultiLineEqual_L1282_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "assertIsInstance" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, g4, .str "First argument is not a string"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "assertIsInstance" (m9)) →
    (ConcreteGlobalRead (rt7) f "str" (g11)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg2, g11, .str "Second argument is not a string"])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteCompare 119 (arg1) (arg2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt7 rt14 k_4 arg0 m2 arg1 g4 call6 m9 arg2 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hlg_4 hcall_0 hp_8 hgm_9 hlg_10 hcall_1 hp_14 hcm_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt8 := rt7
  let rt12 := rt8
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertMultiLineEqual_L1282_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt14 rt15 k_4 arg0 m2 .null arg1 g4 call6 m9 .null arg2 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (arg5 : Val) (arg3 : Val) (g1 : Val) (arg1 : Val) (arg2 : Val) (res3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertNotAlmostEqual_L1005_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[5]? = some arg5) →
    ((arg5 : Val) ≠ Val.none) →
    ((arg3 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "abs" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (arg1) (arg2) (res3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [res3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteCompare 88 (arg1) (arg2) (.bool false)) →
    (ConcreteCompare 148 (call5) (arg5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 arg5 arg3 g1 arg1 arg2 res3 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hbo_7 hcall_0 hp_11 hp_12 hcm_13 hcm_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertNotAlmostEqual_L1005_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 arg5 arg3 g1 arg1 arg2 res3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertNotEqual_L951_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 119 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_case_py_TestCase_assertNotEqual_L951_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_loader_py_TestLoader__get_name_from_path_L361_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_top_level_dir" (a2)) →
    (ConcreteCompare 88 (arg1) (a2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.str ".") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P f rt arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_loader_py_TestLoader__get_name_from_path_L361_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (g8 : Val) (call10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_mock_py__Sentinel___getattr___L331_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "__bases__") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sentinels" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "setdefault" (m6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_SentinelObject" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1, call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt11 rt13 arg1 arg0 a4 m6 g8 call10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hga_3 hgm_4 hlg_5 hcall_0 hp_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt5
  have hw := (PyLean.Bytecode.Wave22bo.w22bo_Lib_unittest_mock_py__Sentinel___getattr___L331_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt11 rt13 arg1 arg0 a4 m6 .null g8 call10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_L2365_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "await_count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_L2365_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_once_L2373_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "await_count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 1) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_once_L2373_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_once_with_L2400_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "await_count" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_once_with_L2400_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt5 : Rt) (rt9 : Rt) (rt10 : Rt) (rt12 : Rt) (rt19 : Rt) (rt21 : Rt) (rt24 : Rt) (rt26 : Rt) (rt28 : Rt) (rt33 : Rt) (rt37 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (dv4 : Val) (a7 : Val) (fn8 : Val) (dv11 : Val) (m14 : Val) (g16 : Val) (dv18 : Val) (dv20 : Val) (callkw23 : Val) (call25 : Val) (dv27 : Val) (m30 : Val) (dv32 : Val) (a35 : Val) (call36 : Val) (kw22 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_with_L2382_code k_3 k_4)) →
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
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg2)) } = rt3) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv4 rt5) →
    ((dv4 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt5) (dv4) "await_args" (a7)) →
    ((a7 : Val) ≠ Val.none) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt5 with heap := (rt5).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn8 rt9) →
    ((setFuncAttrBody 8 (.ref (rt5).heap.size) (fn8) : RM Unit) (rt9) = .ok () rt10) →
    (4 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt10) = .ok dv11 rt12) →
    ((dv11 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt12) (dv11) "_call_matcher" (m14)) →
    (ConcreteGlobalRead (rt12) f "_Call" (g16)) →
    (cellGet (Val.ref (rt1).heap.size) (rt12) = .ok dv18 rt19) →
    ((dv18 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt2).heap.size) (rt19) = .ok dv20 rt21) →
    ((dv20 : Val) ≠ Val.null) →
    (kwNames (k_4) ({ rt21 with heap := (rt21).heap.push (.tuple ([dv18, dv20] : List Val).toArray) }) = .ok kw22 ({ rt21 with heap := (rt21).heap.push (.tuple ([dv18, dv20] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [.ref (rt21).heap.size, .bool true])) (kw22) ({ rt21 with heap := (rt21).heap.push (.tuple ([dv18, dv20] : List Val).toArray) }) (rt24) (callkw23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [callkw23])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt26) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt28) (dv27) "_call_matcher" (m30)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt28) = .ok dv32 rt33) →
    ((dv32 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt33) (dv32) "await_args" (a35)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [a35])) ([]) (rt33) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteCompare 119 (call36) (call25) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt1 rt2 rt3 rt5 rt9 rt10 rt12 rt19 rt21 rt24 rt26 rt28 rt33 rt37 k_3 k_4 arg0 arg1 arg2 dv4 a7 fn8 dv11 m14 g16 dv18 dv20 callkw23 call25 dv27 m30 dv32 a35 call36 kw22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hga_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hgm_18 hlg_19 hp_20 hp_21 hp_22 hp_23 hp_24 hcall_0 hp_28 hcall_1 hp_32 hp_33 hp_34 hp_35 hgm_36 hp_37 hp_38 hga_39 hcall_2 hp_43 hp_44 hcm_45
  let rt6 := rt5
  let rt13 := rt12
  let rt17 := rt13
  let rt29 := rt28
  let rt34 := rt33
  let rt38 := rt37
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_awaited_with_L2382_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt10 rt12 rt13 rt17 rt19 rt21 rt24 rt26 rt28 rt29 rt33 rt34 rt37 rt38 k_3 k_4 arg0 arg1 arg2 dv4 a7 fn8 dv11 m14 .null g16 dv18 dv20 callkw23 call25 dv27 m30 .null dv32 a35 call36 kw22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) hp_20 hp_21 hp_22 hp_23 hp_24 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_28 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_32 hp_33 hp_34 hp_35 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) hp_37 hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_43 hp_44 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_45)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_not_awaited_L2468_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "await_count" (a2)) →
    (ConcreteCompare 119 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_AsyncMockMixin_assert_not_awaited_L2468_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (rt22 : Rt) (rt25 : Rt) (rt30 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (call13 : Val) (a16 : Val) (g19 : Val) (call21 : Val) (m27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock__extract_mock_name_L740_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_mock_new_name" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }) (arg0) "_mock_new_parent" (a4)) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }).heap.size) (.bool false)) →
    ((a4 : Val) = Val.none) →
    (ConcreteGlobalRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }).heap.push (.list ([.str "()"] : List Val).toArray) }) f "list" (g7)) →
    (ConcreteGlobalRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }).heap.push (.list ([.str "()"] : List Val).toArray) }) f "reversed" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a2] : List Val).toArray) }).heap.push (.list ([.str "()"] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "_mock_name" (a16)) →
    (ConcreteTruthy (rt14) (a16) true) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "len" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [call13])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteCompare 148 (call21) (Val.int 1) (.bool false)) →
    (ConcreteSetItem (rt22) (rt25) (call13) (Val.int 0) (a16)) →
    (ConcreteMethodRead (rt25) (.str "") "join" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [call13])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (call29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt12 rt14 rt22 rt25 rt30 k_3 arg0 a2 a4 g7 g9 call11 call13 a16 g19 call21 m27 call29 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hp_5 hp_6 hcm_7 hp_8 hlg_9 hlg_10 hcall_0 hp_14 hcall_1 hp_18 hp_19 hga_20 htr_21 hp_22 hlg_23 hcall_2 hp_27 hcm_28 hsi_29 hgm_30 hcall_3 hp_34
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := { rt1 with heap := (rt1).heap.push (.list ([a2] : List Val).toArray) }
  let rt5 := { rt3 with heap := (rt3).heap.push (.list ([.str "()"] : List Val).toArray) }
  let rt8 := rt5
  let rt10 := rt8
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt23 := rt22
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock__extract_mock_name_L740_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt10 rt12 rt14 rt15 rt18 rt20 rt22 rt23 rt25 rt26 rt30 k_3 arg0 a2 a4 g7 g9 call11 call13 a16 g19 call21 m27 .null call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_called_L949_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "call_count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_called_L949_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_called_once_L957_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "call_count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 1) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_called_once_L957_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_called_once_with_L989_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "call_count" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_called_once_with_L989_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_not_called_L939_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "call_count" (a2)) →
    (ConcreteCompare 119 (a2) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py_NonCallableMock_assert_not_called_L939_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt22 : Rt) (k_1 : Val) (mp1 : Val) (g4 : Val) (arg1 : Val) (call6 : Val) (arg4 : Val) (g16 : Val) (m19 : Val) (arg0 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py__Call___new___L2583_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (6 < f.fast.size) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "len" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg1])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteCompare 88 (call6) (Val.int 3) (.bool false)) →
    (ConcreteCompare 88 (call6) (Val.int 2) (.bool false)) →
    (ConcreteCompare 88 (call6) (Val.int 1) (.bool false)) →
    (ConcreteTruthy (rt7) (arg4) true) →
    (ConcreteGlobalRead (rt7) f "tuple" (g16)) →
    (ConcreteMethodRead (rt7) (g16) "__new__" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [arg0, .ref (rt7).heap.size])) ([]) ({ rt7 with heap := (rt7).heap.push (.tuple ([k_1, mp1] : List Val).toArray) }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt2 rt7 rt22 k_1 mp1 g4 arg1 call6 arg4 g16 m19 arg0 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_6 hlg_7 hcall_0 hp_11 hp_12 hcm_13 hcm_14 hcm_15 htr_16 hlg_17 hgm_18 hcall_1 hp_22
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt7
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := rt12
  let rt17 := rt15
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22bp.w22bp_Lib_unittest_mock_py__Call___new___L2583_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt8 rt10 rt12 rt15 rt17 rt18 rt22 k_1 mp1 g4 arg1 call6 arg4 g16 m19 .null arg0 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun e => concrete_dictFromItems_nil e _ _) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard176_bridge_count : Nat := 75
def shard176_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard176_bridge_thm : shard176_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-176"
    pyFile := "Lib/turtledemo/nim.py"
    pyFns := ["libBridgesExt_shard_176"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (52 ok, 23 err; 42 pure, 33 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt176.lean"
    status := .proven
    prop := ``shard176_bridge_spec
    thm := some ``shard176_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt176
