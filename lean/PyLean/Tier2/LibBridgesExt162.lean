import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22ai
import PyLean.Bytecode.Wave22aj
import PyLean.Bytecode.Wave22ak
import PyLean.Bytecode.Wave22al

/-!
PyLean.Tier2.LibBridgesExt162 — Auto-generated ConcreteBridgeExt2 Shards (Shard 162, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt162

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_mode_L168_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_mode" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_MODE_WRITE" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.str "wb") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt arg0 a2 g3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_mode_L168_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_name_L163_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_not_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_fp" (a7)) →
    (ConcreteAttrRead2 (rt5) (a7) "name" (a9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (a9) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 a9 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hga_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_name_L163_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 arg0 m2 .null call4 a7 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (a9 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_read1_L210_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_can_read" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_buffer" (a9)) →
    (ConcreteMethodRead (rt5) (a9) "read1" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 rt14 arg0 m2 call4 arg1 a9 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hcm_7 hga_8 hgm_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_read1_L210_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt10 rt14 arg0 m2 .null call4 arg1 a9 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (g8 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_tell_L271_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_not_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_mode" (a7)) →
    (ConcreteGlobalRead (rt5) f "_MODE_READ" (g8)) →
    (ConcreteCompare 88 (a7) (g8) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_pos" (a13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (a13) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 g8 a13 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hlg_7 hcm_8 hga_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile_tell_L271_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt12 arg0 m2 .null call4 a7 g8 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt14 : Rt) (rt27 : Rt) (g1 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call3 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (a20 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_decompress_L339_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "LZMADecompressor" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, arg2, arg3])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt4) (call3) "decompress" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt9) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call8])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (call3) "eof" (a16)) →
    (ConcreteTruthy (rt14) (a16) true) →
    (ConcreteAttrRead2 (rt14) (call3) "unused_data" (a20)) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt14) (a20) false) →
    (ConcreteMethodRead (rt14) (.bytes []) "join" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt14) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt4 rt9 rt14 rt27 g1 arg1 arg2 arg3 call3 m6 arg0 call8 m11 call13 a16 a20 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hp_10 hgm_11 hcall_1 hp_15 hp_16 hgm_17 hcall_2 hp_21 hga_22 htr_23 hga_24 hp_25 htr_26 hgm_27 hcall_3 hp_31
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt5 := rt4
  let rt10 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt22 := rt19
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_decompress_L339_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt14 rt15 rt18 rt19 rt22 rt23 rt27 g1 arg1 arg2 arg3 call3 m6 .null arg0 call8 m11 .null call13 a16 a20 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (k_7 : Val) (arg1 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (callkw13 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_open_L279_code k_7)) →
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
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "t") true) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "b") false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "replace" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "t", .str ""])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "LZMAFile" (g10)) →
    (kwNames (k_7) (rt9) = .ok kw12 (rt9)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0, call8, arg2, arg3, arg4, arg5])) (kw12) (rt9) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteContains (rt14) (arg1) (.str "t") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (callkw13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt9 rt14 k_7 arg1 m6 call8 g10 arg0 arg2 arg3 arg4 arg5 callkw13 kw12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hct_6 hct_7 hgm_8 hcall_0 hp_12 hp_13 hlg_14 hp_15 hcall_1 hp_19 hp_20 hct_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt11 := rt9
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_open_L279_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt14 rt16 k_7 arg1 m6 .null call8 g10 arg0 arg2 arg3 arg4 arg5 callkw13 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_21)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt17 : Rt) (rt24 : Rt) (rt37 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (m12 : Val) (call14 : Val) (call16 : Val) (m21 : Val) (call23 : Val) (m34 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_BabylMessage__explain_to_L1960_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MaildirMessage" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "set" (g9)) →
    (ConcreteMethodRead (rt6) (arg0) "get_labels" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [call14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteContains (rt17) (call16) (.str "unseen") true) →
    (ConcreteMethodRead (rt17) (arg1) "set_subdir" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str "cur"])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteContains (rt24) (call16) (.str "forwarded") false) →
    (ConcreteContains (rt24) (call16) (.str "resent") false) →
    (ConcreteContains (rt24) (call16) (.str "answered") false) →
    (ConcreteContains (rt24) (call16) (.str "deleted") true) →
    (ConcreteMethodRead (rt24) (arg1) "add_flag" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [.str "T"])) ([]) (rt24) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt15 rt17 rt24 rt37 g1 arg1 g3 call5 g9 arg0 m12 call14 call16 m21 call23 m34 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hgm_10 hcall_1 hp_14 hcall_2 hp_18 hp_19 hct_20 hgm_21 hcall_3 hp_25 hct_26 hct_27 hct_28 hct_29 hgm_30 hcall_4 hp_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt19 := rt17
  let rt20 := rt19
  let rt26 := rt24
  let rt28 := rt26
  let rt30 := rt28
  let rt32 := rt30
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_BabylMessage__explain_to_L1960_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt19 rt20 rt24 rt26 rt28 rt30 rt32 rt33 rt37 g1 arg1 g3 call5 g9 arg0 m12 .null call14 call16 m21 .null call23 m34 .null call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_26) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_27) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_28) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt46 : Rt) (rt50 : Rt) (rt58 : Rt) (rt60 : Rt) (rt62 : Rt) (rt63 : Rt) (rt69 : Rt) (rt71 : Rt) (rt72 : Rt) (rt78 : Rt) (rt79 : Rt) (rt86 : Rt) (rt93 : Rt) (rt94 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (g22 : Val) (res24 : Val) (g30 : Val) (res32 : Val) (m39 : Val) (g41 : Val) (g43 : Val) (call45 : Val) (res47 : Val) (call49 : Val) (g51 : Val) (g53 : Val) (g55 : Val) (call57 : Val) (call59 : Val) (call61 : Val) (g64 : Val) (g66 : Val) (call68 : Val) (call70 : Val) (g73 : Val) (a76 : Val) (call77 : Val) (a81 : Val) (m83 : Val) (call85 : Val) (a88 : Val) (m90 : Val) (call92 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl__generate_toc_L1415_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (a2) "seek" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 0])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) (arg0) "_file" (a9)) →
    (ConcreteMethodRead ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) (a9) "readline" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "_file" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "tell" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "linesep" (g22)) →
    (ConcreteBinOp2 (rt21) 0 (.bytes [31, 12]) (g22) (res24)) →
    (ConcreteCompare 88 (call13) (res24) (.bool false)) →
    (ConcreteCompare 88 (call13) (.bytes [31]) (.bool false)) →
    (ConcreteGlobalRead (rt21) f "linesep" (g30)) →
    (ConcreteBinOp2 (rt21) 0 (.bytes [31]) (g30) (res32)) →
    (ConcreteCompare 88 (call13) (res32) (.bool false)) →
    (ConcreteTruthy (rt21) (call13) false) →
    (ConcreteMethodRead (rt21) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size) "append" (m39)) →
    (ConcreteGlobalRead (rt21) f "len" (g41)) →
    (ConcreteGlobalRead (rt21) f "linesep" (g43)) →
    (ConcreteExtCall2 ext (g41) ((withSelf (.null) [g43])) ([]) (rt21) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteBinOp2 (rt46) 10 (Val.int 0) (call45) (res47)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [res47])) ([]) (rt46) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteGlobalRead (rt50) f "dict" (g51)) →
    (ConcreteGlobalRead (rt50) f "enumerate" (g53)) →
    (ConcreteGlobalRead (rt50) f "zip" (g55)) →
    (ConcreteExtCall2 ext (g55) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size])) ([]) (rt50) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteExtCall2 ext (g53) ((withSelf (.null) [call57])) ([]) (rt58) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (ConcreteExtCall2 ext (g51) ((withSelf (.null) [call59])) ([]) (rt60) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (ConcreteAttrWrite (rt62) (rt63) (arg0) "_toc" (call61)) →
    (ConcreteGlobalRead (rt63) f "dict" (g64)) →
    (ConcreteGlobalRead (rt63) f "enumerate" (g66)) →
    (ConcreteExtCall2 ext (g66) ((withSelf (.null) [.ref (rt7).heap.size])) ([]) (rt63) (rt69) (call68)) →
    (rt69.pendingExc = .null) →
    (ConcreteExtCall2 ext (g64) ((withSelf (.null) [call68])) ([]) (rt69) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (ConcreteAttrWrite (rt71) (rt72) (arg0) "_labels" (call70)) →
    (ConcreteGlobalRead (rt72) f "len" (g73)) →
    (ConcreteAttrRead2 (rt72) (arg0) "_toc" (a76)) →
    (ConcreteExtCall2 ext (g73) ((withSelf (.null) [a76])) ([]) (rt72) (rt78) (call77)) →
    (rt78.pendingExc = .null) →
    (ConcreteAttrWrite (rt78) (rt79) (arg0) "_next_key" (call77)) →
    (ConcreteAttrRead2 (rt79) (arg0) "_file" (a81)) →
    (ConcreteMethodRead (rt79) (a81) "seek" (m83)) →
    (ConcreteExtCall2 ext (m83) ((withSelf (.null) [Val.int 0, Val.int 2])) ([]) (rt79) (rt86) (call85)) →
    (rt86.pendingExc = .null) →
    (ConcreteAttrRead2 (rt86) (arg0) "_file" (a88)) →
    (ConcreteMethodRead (rt86) (a88) "tell" (m90)) →
    (ConcreteExtCall2 ext (m90) ((withSelf (.null) [])) ([]) (rt86) (rt93) (call92)) →
    (rt93.pendingExc = .null) →
    (ConcreteAttrWrite (rt93) (rt94) (arg0) "_file_length" (call92)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 94) f none rt = .ok (.none) { rt94 with pyRecursionRemaining := (rt94).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt7 rt14 rt21 rt46 rt50 rt58 rt60 rt62 rt63 rt69 rt71 rt72 rt78 rt79 rt86 rt93 rt94 k_2 arg0 a2 m4 call6 a9 m11 call13 a16 m18 call20 g22 res24 g30 res32 m39 g41 g43 call45 res47 call49 g51 g53 g55 call57 call59 call61 g64 g66 call68 call70 g73 a76 call77 a81 m83 call85 a88 m90 call92 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hp_10 hp_11 hga_12 hgm_13 hcall_1 hp_17 hp_18 hga_19 hgm_20 hcall_2 hp_24 hp_25 hlg_26 hbo_27 hcm_28 hcm_29 hlg_30 hbo_31 hcm_32 htr_33 hgm_34 hlg_35 hlg_36 hcall_3 hp_40 hbo_41 hcall_4 hp_45 hlg_46 hlg_47 hlg_48 hcall_5 hp_52 hcall_6 hp_56 hcall_7 hp_60 hsa_61 hlg_62 hlg_63 hcall_8 hp_67 hcall_9 hp_71 hsa_72 hlg_73 hga_74 hcall_10 hp_78 hsa_79 hga_80 hgm_81 hcall_11 hp_85 hga_86 hgm_87 hcall_12 hp_91 hsa_92
  let rt1 := { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt1
  let rt8 := { rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }
  let rt10 := rt8
  let rt15 := rt14
  let rt17 := rt15
  let rt23 := rt21
  let rt25 := rt23
  let rt26 := rt25
  let rt28 := rt26
  let rt31 := rt28
  let rt33 := rt31
  let rt34 := rt33
  let rt37 := rt34
  let rt38 := rt37
  let rt42 := rt38
  let rt44 := rt42
  let rt48 := rt46
  let rt52 := rt50
  let rt54 := rt52
  let rt56 := rt54
  let rt65 := rt63
  let rt67 := rt65
  let rt74 := rt72
  let rt75 := rt74
  let rt80 := rt79
  let rt82 := rt80
  let rt87 := rt86
  let rt89 := rt87
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl__generate_toc_L1415_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt23 rt25 rt26 rt28 rt31 rt33 rt34 rt37 rt38 rt42 rt44 rt46 rt48 rt50 rt52 rt54 rt56 rt58 rt60 rt62 rt63 rt65 rt67 rt69 rt71 rt72 rt74 rt75 rt78 rt79 rt80 rt82 rt86 rt87 rt89 rt93 rt94 k_2 arg0 a2 m4 .null call6 a9 m11 .null call13 a16 m18 .null call20 g22 res24 g30 res32 m39 .null g41 g43 call45 res47 call49 g51 g53 g55 call57 call59 call61 g64 g66 call68 call70 g73 a76 call77 a81 m83 .null call85 a88 m90 .null call92
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_32) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_40 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_45 (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_52 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_56 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_60 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_61) (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (concrete_loadGlobal_of_read _ _ _ _ hlg_63) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_67 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_71 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_72) (concrete_loadGlobal_of_read _ _ _ _ hlg_73) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_74) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_78 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_79) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_80) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_81) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_85 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_86) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_87) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_91 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_92)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt17 : Rt) (rt19 : Rt) (rt24 : Rt) (rt39 : Rt) (k_3 : Val) (g1 : Val) (res3 : Val) (g5 : Val) (res7 : Val) (res9 : Val) (arg0 : Val) (m12 : Val) (call14 : Val) (fn16 : Val) (call18 : Val) (m21 : Val) (call23 : Val) (res25 : Val) (g27 : Val) (res29 : Val) (res31 : Val) (res33 : Val) (arg1 : Val) (m36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl__pre_mailbox_hook_L1445_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "linesep" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.bytes [66, 65, 66, 89, 76, 32, 79, 80, 84, 73, 79, 78, 83, 58]) (g1) (res3)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "linesep" (g5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.bytes [86, 101, 114, 115, 105, 111, 110, 58, 32, 53]) (g5) (res7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (res3) (res7) (res9)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_labels" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt15) = .ok fn16 rt17) →
    (ConcreteExtCall2 ext (fn16) ((withSelf (call14) [])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt19) (.bytes [44]) "join" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [call18])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteBinOp2 (rt24) 0 (.bytes [76, 97, 98, 101, 108, 115, 58]) (call23) (res25)) →
    (ConcreteGlobalRead (rt24) f "linesep" (g27)) →
    (ConcreteBinOp2 (rt24) 0 (res25) (g27) (res29)) →
    (ConcreteBinOp2 (rt24) 13 (res9) (res29) (res31)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt24) 13 (res31) (.bytes [31]) (res33)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt24) (arg1) "write" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [res33])) ([]) (rt24) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt15 rt17 rt19 rt24 rt39 k_3 g1 res3 g5 res7 res9 arg0 m12 call14 fn16 call18 m21 call23 res25 g27 res29 res31 res33 arg1 m36 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hbo_3 hp_4 hlg_5 hbo_6 hbo_7 hp_8 hgm_9 hcall_0 hp_13 hp_14 hp_15 hcall_1 hp_19 hp_20 hgm_21 hcall_2 hp_25 hbo_26 hlg_27 hbo_28 hbo_29 hp_30 hbo_31 hp_32 hgm_33 hcall_3 hp_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt20 := rt19
  let rt26 := rt24
  let rt28 := rt26
  let rt30 := rt28
  let rt32 := rt30
  let rt34 := rt32
  let rt35 := rt34
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl__pre_mailbox_hook_L1445_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt19 rt20 rt24 rt26 rt28 rt30 rt32 rt34 rt35 rt39 k_3 g1 res3 g5 res7 res9 arg0 m12 .null call14 fn16 call18 m21 .null call23 res25 g27 res29 res31 res33 arg1 m36 .null call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) hp_30 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl_get_bytes_L1380_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lookup" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl_get_bytes_L1380_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl_get_message_L1352_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lookup" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Babyl_get_message_L1352_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt15 : Rt) (rt19 : Rt) (rt43 : Rt) (rt45 : Rt) (rt50 : Rt) (rt56 : Rt) (rt66 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (a9 : Val) (g10 : Val) (arg1 : Val) (call12 : Val) (call14 : Val) (g16 : Val) (call18 : Val) (a21 : Val) (g24 : Val) (a27 : Val) (g28 : Val) (a31 : Val) (g32 : Val) (a35 : Val) (g36 : Val) (a39 : Val) (res40 : Val) (call42 : Val) (call44 : Val) (m47 : Val) (arg2 : Val) (call49 : Val) (g51 : Val) (g53 : Val) (call55 : Val) (a60 : Val) (g63 : Val) (call65 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH___setitem___L1062_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "join" (m6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_path" (a9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a9, call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "open" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [call14, .str "rb+"])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt19) (arg0) "_locked" (a21)) →
    (ConcreteTruthy (rt19) (a21) false) →
    (ConcreteGlobalRead (rt19) f "os" (g24)) →
    (ConcreteAttrRead2 (rt19) (g24) "close" (a27)) →
    (ConcreteGlobalRead (rt19) f "os" (g28)) →
    (ConcreteAttrRead2 (rt19) (g28) "open" (a31)) →
    (ConcreteGlobalRead (rt19) f "os" (g32)) →
    (ConcreteAttrRead2 (rt19) (g32) "O_WRONLY" (a35)) →
    (ConcreteGlobalRead (rt19) f "os" (g36)) →
    (ConcreteAttrRead2 (rt19) (g36) "O_TRUNC" (a39)) →
    (ConcreteBinOp2 (rt19) 7 (a35) (a39) (res40)) →
    (ConcreteExtCall2 ext (a31) ((withSelf (.null) [call14, res40])) ([]) (rt19) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteExtCall2 ext (a27) ((withSelf (.null) [call42])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteMethodRead (rt45) (arg0) "_dump_message" (m47)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [arg2, call18])) ([]) (rt45) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteGlobalRead (rt50) f "isinstance" (g51)) →
    (ConcreteGlobalRead (rt50) f "MHMessage" (g53)) →
    (ConcreteExtCall2 ext (g51) ((withSelf (.null) [arg2, g53])) ([]) (rt50) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteTruthy (rt56) (call55) false) →
    (ConcreteAttrRead2 (rt56) (arg0) "_locked" (a60)) →
    (ConcreteTruthy (rt56) (a60) false) →
    (ConcreteGlobalRead (rt56) f "_sync_close" (g63)) →
    (ConcreteExtCall2 ext (g63) ((withSelf (.null) [call18])) ([]) (rt56) (rt66) (call65)) →
    (rt66.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt66 with pyRecursionRemaining := (rt66).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt13 rt15 rt19 rt43 rt45 rt50 rt56 rt66 g1 a4 m6 arg0 a9 g10 arg1 call12 call14 g16 call18 a21 g24 a27 g28 a31 g32 a35 g36 a39 res40 call42 call44 m47 arg2 call49 g51 g53 call55 a60 g63 call65 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hgm_5 hga_6 hlg_7 hcall_0 hp_11 hcall_1 hp_15 hp_16 hlg_17 hcall_2 hp_21 hp_22 hga_23 htr_24 hlg_25 hga_26 hlg_27 hga_28 hlg_29 hga_30 hlg_31 hga_32 hbo_33 hcall_3 hp_37 hcall_4 hp_41 hgm_42 hcall_5 hp_46 hlg_47 hlg_48 hcall_6 hp_52 htr_53 hga_54 htr_55 hlg_56 hcall_7 hp_60
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt11 := rt8
  let rt17 := rt15
  let rt20 := rt19
  let rt23 := rt20
  let rt25 := rt23
  let rt26 := rt25
  let rt29 := rt26
  let rt30 := rt29
  let rt33 := rt30
  let rt34 := rt33
  let rt37 := rt34
  let rt38 := rt37
  let rt41 := rt38
  let rt46 := rt45
  let rt52 := rt50
  let rt54 := rt52
  let rt58 := rt56
  let rt59 := rt58
  let rt62 := rt59
  let rt64 := rt62
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH___setitem___L1062_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt13 rt15 rt17 rt19 rt20 rt23 rt25 rt26 rt29 rt30 rt33 rt34 rt37 rt38 rt41 rt43 rt45 rt46 rt50 rt52 rt54 rt56 rt58 rt59 rt62 rt64 rt66 g1 a4 m6 .null arg0 a9 g10 arg1 call12 call14 g16 call18 a21 g24 a27 g28 a31 g32 a35 g36 a39 res40 call42 call44 m47 .null arg2 call49 g51 g53 call55 a60 g63 call65
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_52 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_53) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_54) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_55) (concrete_loadGlobal_of_read _ _ _ _ hlg_56) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_60

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH__open_mh_sequences_file_L1156_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH__open_mh_sequences_file_L1156_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt24 : Rt) (rt26 : Rt) (rt30 : Rt) (rt39 : Rt) (rt45 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val) (g12 : Val) (a15 : Val) (m17 : Val) (a20 : Val) (g21 : Val) (call23 : Val) (call25 : Val) (g27 : Val) (call29 : Val) (a32 : Val) (m36 : Val) (arg1 : Val) (call38 : Val) (g40 : Val) (g42 : Val) (call44 : Val) (a49 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_add_L1014_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "keys" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteCompare 88 (call8) (Val.int 0) (.bool true)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "os" (g12)) →
    (ConcreteAttrRead2 (rt9) (g12) "path" (a15)) →
    (ConcreteMethodRead (rt9) (a15) "join" (m17)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_path" (a20)) →
    (ConcreteGlobalRead (rt9) f "str" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [Val.int 1])) ([]) (rt9) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [a20, call23])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt26) f "_create_carefully" (g27)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [call25])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt30) (arg0) "_locked" (a32)) →
    (ConcreteTruthy (rt30) (a32) false) →
    (ConcreteMethodRead (rt30) (arg0) "_dump_message" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [arg1, call29])) ([]) (rt30) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteGlobalRead (rt39) f "isinstance" (g40)) →
    (ConcreteGlobalRead (rt39) f "MHMessage" (g42)) →
    (ConcreteExtCall2 ext (g40) ((withSelf (.null) [arg1, g42])) ([]) (rt39) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteTruthy (rt45) (call44) false) →
    (ConcreteAttrRead2 (rt45) (arg0) "_locked" (a49)) →
    (ConcreteTruthy (rt45) (a49) false) →
    (ConcreteTruthy (rt45) (.bool false) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (Val.int 1) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt5 rt9 rt24 rt26 rt30 rt39 rt45 arg0 m2 call4 g6 call8 g12 a15 m17 a20 g21 call23 call25 g27 call29 a32 m36 arg1 call38 g40 g42 call44 a49 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13 hp_14 hlg_15 hga_16 hgm_17 hga_18 hlg_19 hcall_2 hp_23 hcall_3 hp_27 hp_28 hlg_29 hcall_4 hp_33 hp_34 hp_35 hga_36 htr_37 hgm_38 hcall_5 hp_42 hlg_43 hlg_44 hcall_6 hp_48 htr_49 hga_50 htr_51 htr_52
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  let rt13 := rt10
  let rt14 := rt13
  let rt16 := rt14
  let rt19 := rt16
  let rt22 := rt19
  let rt28 := rt26
  let rt31 := rt30
  let rt34 := rt31
  let rt35 := rt34
  let rt41 := rt39
  let rt43 := rt41
  let rt47 := rt45
  let rt48 := rt47
  let rt51 := rt48
  let rt53 := rt51
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_add_L1014_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt14 rt16 rt19 rt22 rt24 rt26 rt28 rt30 rt31 rt34 rt35 rt39 rt41 rt43 rt45 rt47 rt48 rt51 rt53 arg0 m2 .null call4 g6 call8 g12 a15 m17 .null a20 g21 call23 call25 g27 call29 a32 m36 .null arg1 call38 g40 g42 call44 a49
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 hp_34 hp_35 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_51) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_52)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_get_message_L1086_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_locked" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "OSError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_get_message_L1086_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_pack_L1281_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_sequences" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_pack_L1281_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt17 : Rt) (rt27 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (a9 : Val) (arg1 : Val) (call10 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (g22 : Val) (a25 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_remove_folder_L1212_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "join" (m6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_path" (a9)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a9, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "os" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "listdir" (a15)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [call10])) ([]) (rt11) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (call16) (.ref (rt17).heap.size) (.bool false)) →
    (ConcreteCompare 88 (call16) (.ref ({ rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) }).heap.size) (.bool true)) →
    (ConcreteGlobalRead ({ { rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) } with heap := ({ rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) f "os" (g22)) →
    (ConcreteAttrRead2 ({ { rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) } with heap := ({ rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (g22) "rmdir" (a25)) →
    (ConcreteExtCall2 ext (a25) ((withSelf (.null) [call10])) ([]) ({ { rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) } with heap := ({ rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt11 rt17 rt27 g1 a4 m6 arg0 a9 arg1 call10 g12 a15 call16 g22 a25 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hcall_1 hp_16 hp_17 hcm_18 hcm_19 hlg_20 hga_21 hcall_2 hp_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt18 := { rt17 with heap := (rt17).heap.push (.list ([.str ".mh_sequences"] : List Val).toArray) }
  let rt20 := { rt18 with heap := (rt18).heap.push (.list ([] : List Val).toArray) }
  let rt23 := rt20
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MH_remove_folder_L1212_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt13 rt14 rt17 rt18 rt20 rt23 rt24 rt27 g1 a4 m6 .null arg0 a9 arg1 call10 g12 a15 call16 g22 a25 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt30 : Rt) (rt42 : Rt) (rt44 : Rt) (rt46 : Rt) (rt47 : Rt) (rt53 : Rt) (rt54 : Rt) (rt61 : Rt) (rt68 : Rt) (rt69 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (m23 : Val) (g25 : Val) (res27 : Val) (call29 : Val) (g35 : Val) (g37 : Val) (g39 : Val) (call41 : Val) (call43 : Val) (call45 : Val) (g48 : Val) (a51 : Val) (call52 : Val) (a56 : Val) (m58 : Val) (call60 : Val) (a63 : Val) (m65 : Val) (call67 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MMDF__generate_toc_L970_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (a2) "seek" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 0])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "_file" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "readline" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "_file" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "tell" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt21) (call13) "startswith" (m23)) →
    (ConcreteGlobalRead (rt21) f "linesep" (g25)) →
    (ConcreteBinOp2 (rt21) 0 (.bytes [1, 1, 1, 1]) (g25) (res27)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [res27])) ([]) (rt21) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteTruthy (rt30) (call29) false) →
    (ConcreteTruthy (rt30) (call13) false) →
    (ConcreteGlobalRead (rt30) f "dict" (g35)) →
    (ConcreteGlobalRead (rt30) f "enumerate" (g37)) →
    (ConcreteGlobalRead (rt30) f "zip" (g39)) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size])) ([]) (rt30) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [call41])) ([]) (rt42) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteExtCall2 ext (g35) ((withSelf (.null) [call43])) ([]) (rt44) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteAttrWrite (rt46) (rt47) (arg0) "_toc" (call45)) →
    (ConcreteGlobalRead (rt47) f "len" (g48)) →
    (ConcreteAttrRead2 (rt47) (arg0) "_toc" (a51)) →
    (ConcreteExtCall2 ext (g48) ((withSelf (.null) [a51])) ([]) (rt47) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteAttrWrite (rt53) (rt54) (arg0) "_next_key" (call52)) →
    (ConcreteAttrRead2 (rt54) (arg0) "_file" (a56)) →
    (ConcreteMethodRead (rt54) (a56) "seek" (m58)) →
    (ConcreteExtCall2 ext (m58) ((withSelf (.null) [Val.int 0, Val.int 2])) ([]) (rt54) (rt61) (call60)) →
    (rt61.pendingExc = .null) →
    (ConcreteAttrRead2 (rt61) (arg0) "_file" (a63)) →
    (ConcreteMethodRead (rt61) (a63) "tell" (m65)) →
    (ConcreteExtCall2 ext (m65) ((withSelf (.null) [])) ([]) (rt61) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    (ConcreteAttrWrite (rt68) (rt69) (arg0) "_file_length" (call67)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 68) f none rt = .ok (.none) { rt69 with pyRecursionRemaining := (rt69).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt7 rt14 rt21 rt30 rt42 rt44 rt46 rt47 rt53 rt54 rt61 rt68 rt69 arg0 a2 m4 call6 a9 m11 call13 a16 m18 call20 m23 g25 res27 call29 g35 g37 g39 call41 call43 call45 g48 a51 call52 a56 m58 call60 a63 m65 call67 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hp_10 hga_11 hgm_12 hcall_1 hp_16 hp_17 hga_18 hgm_19 hcall_2 hp_23 hp_24 hgm_25 hlg_26 hbo_27 hcall_3 hp_31 htr_32 htr_33 hlg_34 hlg_35 hlg_36 hcall_4 hp_40 hcall_5 hp_44 hcall_6 hp_48 hsa_49 hlg_50 hga_51 hcall_7 hp_55 hsa_56 hga_57 hgm_58 hcall_8 hp_62 hga_63 hgm_64 hcall_9 hp_68 hsa_69
  let rt1 := { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt17 := rt15
  let rt22 := rt21
  let rt26 := rt22
  let rt28 := rt26
  let rt32 := rt30
  let rt34 := rt32
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt49 := rt47
  let rt50 := rt49
  let rt55 := rt54
  let rt57 := rt55
  let rt62 := rt61
  let rt64 := rt62
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MMDF__generate_toc_L970_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt47 rt49 rt50 rt53 rt54 rt55 rt57 rt61 rt62 rt64 rt68 rt69 arg0 a2 m4 .null call6 a9 m11 .null call13 a16 m18 .null call20 m23 .null g25 res27 call29 g35 g37 g39 call41 call43 call45 g48 a51 call52 a56 m58 .null call60 a63 m65 .null call67
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49) (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_55 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_56) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_57) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_58) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_64) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_68 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_69)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Mailbox___enter___L42_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "lock" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (arg0) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Mailbox___enter___L42_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt24 : Rt) (rt34 : Rt) (rt42 : Rt) (rt53 : Rt) (rt58 : Rt) (k_12 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (call9 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (g19 : Val) (a22 : Val) (call23 : Val) (g27 : Val) (g29 : Val) (a32 : Val) (call33 : Val) (g37 : Val) (g39 : Val) (call41 : Val) (arg3 : Val) (m48 : Val) (g50 : Val) (call52 : Val) (arg2 : Val) (m55 : Val) (call57 : Val) (arg0 : Val) (a60 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Mailbox__dump_message_L217_code k_12)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "email" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "message" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "Message" (a8)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteGlobalRead (rt10) f "isinstance" (g13)) →
    (ConcreteGlobalRead (rt10) f "str" (g15)) →
    (ConcreteGlobalRead (rt10) f "bytes" (g17)) →
    (ConcreteGlobalRead (rt10) f "io" (g19)) →
    (ConcreteAttrRead2 (rt10) (g19) "StringIO" (a22)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg1, .ref (rt10).heap.size])) ([]) ({ rt10 with heap := (rt10).heap.push (.tuple ([g15, g17, a22] : List Val).toArray) }) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteTruthy (rt24) (call23) true) →
    (ConcreteGlobalRead (rt24) f "isinstance" (g27)) →
    (ConcreteGlobalRead (rt24) f "io" (g29)) →
    (ConcreteAttrRead2 (rt24) (g29) "StringIO" (a32)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [arg1, a32])) ([]) (rt24) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteTruthy (rt34) (call33) false) →
    (ConcreteGlobalRead (rt34) f "isinstance" (g37)) →
    (ConcreteGlobalRead (rt34) f "str" (g39)) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [arg1, g39])) ([]) (rt34) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteTruthy (rt42) (call41) false) →
    (ConcreteTruthy (rt42) (arg3) false) →
    (ConcreteMethodRead (rt42) (arg1) "replace" (m48)) →
    (ConcreteGlobalRead (rt42) f "linesep" (g50)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [.bytes [10], g50])) ([]) (rt42) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt53) (arg2) "write" (m55)) →
    (ConcreteExtCall2 ext (m55) ((withSelf (.null) [call52])) ([]) (rt53) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteAttrRead2 (rt58) (arg0) "_append_newline" (a60)) →
    (ConcreteTruthy (rt58) (a60) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 53) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt10 rt24 rt34 rt42 rt53 rt58 k_12 g1 arg1 g3 a6 a8 call9 g13 g15 g17 g19 a22 call23 g27 g29 a32 call33 g37 g39 call41 arg3 m48 g50 call52 arg2 m55 call57 arg0 a60 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hga_6 hga_7 hcall_0 hp_11 htr_12 hlg_13 hlg_14 hlg_15 hlg_16 hga_17 hcall_1 hp_21 htr_22 hlg_23 hlg_24 hga_25 hcall_2 hp_29 htr_30 hlg_31 hlg_32 hcall_3 hp_36 htr_37 htr_38 hgm_39 hlg_40 hcall_4 hp_44 hp_45 hgm_46 hcall_5 hp_50 hga_51 htr_52
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt21 := rt20
  let rt26 := rt24
  let rt28 := rt26
  let rt30 := rt28
  let rt31 := rt30
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt44 := rt42
  let rt46 := rt44
  let rt47 := rt46
  let rt51 := rt47
  let rt54 := rt53
  let rt59 := rt58
  let rt62 := rt59
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Mailbox__dump_message_L217_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt24 rt26 rt28 rt30 rt31 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt47 rt51 rt53 rt54 rt58 rt59 rt62 k_12 g1 arg1 g3 a6 a8 call9 g13 g15 g17 g19 a22 call23 g27 g29 a32 call33 g37 g39 call41 arg3 m48 .null g50 call52 arg2 m55 .null call57 arg0 a60
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44 hp_45 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_50 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_52)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (call10 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Mailbox_get_string_L90_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "email" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "message_from_bytes" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_bytes" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteMethodRead (rt11) (call10) "as_string" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt9 rt11 rt16 g1 a4 arg0 m6 arg1 call8 call10 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 hcall_1 hp_12 hgm_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Mailbox_get_string_L90_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt12 rt16 g1 a4 arg0 m6 .null arg1 call8 call10 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt22 : Rt) (rt30 : Rt) (rt38 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (g19 : Val) (call21 : Val) (g25 : Val) (g27 : Val) (call29 : Val) (g33 : Val) (g35 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MaildirMessage__explain_to_L1674_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MaildirMessage" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "_mboxMMDFMessage" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "isinstance" (g17)) →
    (ConcreteGlobalRead (rt14) f "MHMessage" (g19)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg1, g19])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) false) →
    (ConcreteGlobalRead (rt22) f "isinstance" (g25)) →
    (ConcreteGlobalRead (rt22) f "BabylMessage" (g27)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [arg1, g27])) ([]) (rt22) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteTruthy (rt30) (call29) false) →
    (ConcreteGlobalRead (rt30) f "isinstance" (g33)) →
    (ConcreteGlobalRead (rt30) f "Message" (g35)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [arg1, g35])) ([]) (rt30) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteTruthy (rt38) (call37) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt6 rt14 rt22 rt30 rt38 g1 arg1 g3 call5 g9 g11 call13 g17 g19 call21 g25 g27 call29 g33 g35 call37 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14 hlg_15 hlg_16 hcall_2 hp_20 htr_21 hlg_22 hlg_23 hcall_3 hp_27 htr_28 hlg_29 hlg_30 hcall_4 hp_34 htr_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt26 := rt24
  let rt28 := rt26
  let rt32 := rt30
  let rt34 := rt32
  let rt36 := rt34
  let rt40 := rt38
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MaildirMessage__explain_to_L1674_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 g1 arg1 g3 call5 g9 g11 call13 g17 g19 call21 g25 g27 call29 g33 g35 call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_35)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MaildirMessage_set_subdir_L1625_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "new") (.bool true)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_subdir" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt3 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hsa_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_MaildirMessage_set_subdir_L1625_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir___len___L470_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_refresh" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_toc" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 rt11 arg0 m2 call4 g6 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hlg_6 hga_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir___len___L470_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 arg0 m2 .null call4 g6 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (rt21 : Rt) (rt32 : Rt) (rt41 : Rt) (rt52 : Rt) (rt65 : Rt) (rt71 : Rt) (rt79 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (m7 : Val) (arg2 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (g16 : Val) (g18 : Val) (call20 : Val) (g24 : Val) (a27 : Val) (m29 : Val) (call31 : Val) (a34 : Val) (m38 : Val) (call40 : Val) (g42 : Val) (a45 : Val) (m47 : Val) (a50 : Val) (call51 : Val) (g53 : Val) (a56 : Val) (m58 : Val) (a61 : Val) (res62 : Val) (call64 : Val) (g66 : Val) (g68 : Val) (call70 : Val) (g74 : Val) (a77 : Val) (call78 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir___setitem___L353_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lookup" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "add" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg2])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg0) "_lookup" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call9])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "isinstance" (g16)) →
    (ConcreteGlobalRead (rt15) f "MaildirMessage" (g18)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg2, g18])) ([]) (rt15) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) false) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "os" (g24)) →
    (ConcreteAttrRead2 (rt21) (g24) "path" (a27)) →
    (ConcreteMethodRead (rt21) (a27) "dirname" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [call4])) ([]) (rt21) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt32) (arg0) "colon" (a34)) →
    (ConcreteContains (rt32) (call4) (a34) false) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt32) (arg0) "discard" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [arg1])) ([]) (rt32) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteGlobalRead (rt41) f "os" (g42)) →
    (ConcreteAttrRead2 (rt41) (g42) "path" (a45)) →
    (ConcreteMethodRead (rt41) (a45) "join" (m47)) →
    (ConcreteAttrRead2 (rt41) (arg0) "_path" (a50)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [a50, call14])) ([]) (rt41) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt52) f "os" (g53)) →
    (ConcreteAttrRead2 (rt52) (g53) "path" (a56)) →
    (ConcreteMethodRead (rt52) (a56) "join" (m58)) →
    (ConcreteAttrRead2 (rt52) (arg0) "_path" (a61)) →
    (ConcreteBinOp2 (rt52) 0 (arg1) (.str "") (res62)) →
    (ConcreteExtCall2 ext (m58) ((withSelf (.null) [a61, call31, res62])) ([]) (rt52) (rt65) (call64)) →
    (rt65.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt65) f "isinstance" (g66)) →
    (ConcreteGlobalRead (rt65) f "MaildirMessage" (g68)) →
    (ConcreteExtCall2 ext (g66) ((withSelf (.null) [arg2, g68])) ([]) (rt65) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (ConcreteTruthy (rt71) (call70) false) →
    (ConcreteGlobalRead (rt71) f "os" (g74)) →
    (ConcreteAttrRead2 (rt71) (g74) "rename" (a77)) →
    (ConcreteExtCall2 ext (a77) ((withSelf (.null) [call51, call64])) ([]) (rt71) (rt79) (call78)) →
    (rt79.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 75) f none rt = .ok (.none) { rt79 with pyRecursionRemaining := (rt79).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt5 rt10 rt15 rt21 rt32 rt41 rt52 rt65 rt71 rt79 arg0 m2 arg1 call4 m7 arg2 call9 m12 call14 g16 g18 call20 g24 a27 m29 call31 a34 m38 call40 g42 a45 m47 a50 call51 g53 a56 m58 a61 res62 call64 g66 g68 call70 g74 a77 call78 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hgm_15 hcall_2 hp_19 hp_20 hlg_21 hlg_22 hcall_3 hp_26 htr_27 hp_28 hlg_29 hga_30 hgm_31 hcall_4 hp_35 hp_36 hga_37 hct_38 hp_39 hgm_40 hcall_5 hp_44 hlg_45 hga_46 hgm_47 hga_48 hcall_6 hp_52 hp_53 hlg_54 hga_55 hgm_56 hga_57 hbo_58 hcall_7 hp_62 hp_63 hlg_64 hlg_65 hcall_8 hp_69 htr_70 hlg_71 hga_72 hcall_9 hp_76
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt17 := rt15
  let rt19 := rt17
  let rt23 := rt21
  let rt25 := rt23
  let rt26 := rt25
  let rt28 := rt26
  let rt33 := rt32
  let rt36 := rt33
  let rt37 := rt36
  let rt43 := rt41
  let rt44 := rt43
  let rt46 := rt44
  let rt49 := rt46
  let rt54 := rt52
  let rt55 := rt54
  let rt57 := rt55
  let rt60 := rt57
  let rt63 := rt60
  let rt67 := rt65
  let rt69 := rt67
  let rt73 := rt71
  let rt75 := rt73
  let rt76 := rt75
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir___setitem___L353_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt17 rt19 rt21 rt23 rt25 rt26 rt28 rt32 rt33 rt36 rt37 rt41 rt43 rt44 rt46 rt49 rt52 rt54 rt55 rt57 rt60 rt63 rt65 rt67 rt69 rt71 rt73 rt75 rt76 rt79 arg0 m2 .null arg1 call4 m7 .null arg2 call9 m12 .null call14 g16 g18 call20 g24 a27 m29 .null call31 a34 m38 .null call40 g42 a45 m47 .null a50 call51 g53 a56 m58 .null a61 res62 call64 g66 g68 call70 g74 a77 call78
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 hp_36 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_38) hp_39 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_52 hp_53 (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_55) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_56) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_57) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_58) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_62 hp_63 (concrete_loadGlobal_of_read _ _ _ _ hlg_64) (concrete_loadGlobal_of_read _ _ _ _ hlg_65) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_69 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_70) (concrete_loadGlobal_of_read _ _ _ _ hlg_71) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_72) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_76

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir__refresh_L571_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir__refresh_L571_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt14 : Rt) (rt20 : Rt) (rt33 : Rt) (rt40 : Rt) (rt55 : Rt) (rt61 : Rt) (rt71 : Rt) (rt79 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (call9 : Val) (g11 : Val) (call13 : Val) (g15 : Val) (g17 : Val) (call19 : Val) (g23 : Val) (a26 : Val) (m28 : Val) (a31 : Val) (call32 : Val) (m35 : Val) (a38 : Val) (call39 : Val) (res41 : Val) (g43 : Val) (a46 : Val) (m48 : Val) (a51 : Val) (res52 : Val) (call54 : Val) (g56 : Val) (g58 : Val) (call60 : Val) (g64 : Val) (a67 : Val) (a69 : Val) (call70 : Val) (g72 : Val) (a75 : Val) (a77 : Val) (call78 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_add_L299_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_create_tmp" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "_dump_message" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1, call4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "_sync_close" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call4])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "isinstance" (g15)) →
    (ConcreteGlobalRead (rt14) f "MaildirMessage" (g17)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg1, g17])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) false) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "os" (g23)) →
    (ConcreteAttrRead2 (rt20) (g23) "path" (a26)) →
    (ConcreteMethodRead (rt20) (a26) "basename" (m28)) →
    (ConcreteAttrRead2 (rt20) (call4) "name" (a31)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [a31])) ([]) (rt20) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteMethodRead (rt33) (call32) "split" (m35)) →
    (ConcreteAttrRead2 (rt33) (arg0) "colon" (a38)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [a38])) ([]) (rt33) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteBinOp2 (rt40) 26 (call39) (Val.int 0) (res41)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt40) f "os" (g43)) →
    (ConcreteAttrRead2 (rt40) (g43) "path" (a46)) →
    (ConcreteMethodRead (rt40) (a46) "join" (m48)) →
    (ConcreteAttrRead2 (rt40) (arg0) "_path" (a51)) →
    (ConcreteBinOp2 (rt40) 0 (res41) (.str "") (res52)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [a51, .str "new", res52])) ([]) (rt40) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt55) f "isinstance" (g56)) →
    (ConcreteGlobalRead (rt55) f "MaildirMessage" (g58)) →
    (ConcreteExtCall2 ext (g56) ((withSelf (.null) [arg1, g58])) ([]) (rt55) (rt61) (call60)) →
    (rt61.pendingExc = .null) →
    (ConcreteTruthy (rt61) (call60) false) →
    (ConcreteGlobalRead (rt61) f "os" (g64)) →
    (ConcreteAttrRead2 (rt61) (g64) "link" (a67)) →
    (ConcreteAttrRead2 (rt61) (call4) "name" (a69)) →
    (ConcreteExtCall2 ext (a67) ((withSelf (.null) [a69, call54])) ([]) (rt61) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (ConcreteGlobalRead (rt71) f "os" (g72)) →
    (ConcreteAttrRead2 (rt71) (g72) "remove" (a75)) →
    (ConcreteAttrRead2 (rt71) (call4) "name" (a77)) →
    (ConcreteExtCall2 ext (a75) ((withSelf (.null) [a77])) ([]) (rt71) (rt79) (call78)) →
    (rt79.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 74) f none rt = .ok (res41) { rt79 with pyRecursionRemaining := (rt79).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 rt10 rt14 rt20 rt33 rt40 rt55 rt61 rt71 rt79 arg0 m2 call4 m7 arg1 call9 g11 call13 g15 g17 call19 g23 a26 m28 a31 call32 m35 a38 call39 res41 g43 a46 m48 a51 res52 call54 g56 g58 call60 g64 a67 a69 call70 g72 a75 a77 call78 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hlg_13 hcall_2 hp_17 hlg_18 hlg_19 hcall_3 hp_23 htr_24 hp_25 hp_26 hlg_27 hga_28 hgm_29 hga_30 hcall_4 hp_34 hgm_35 hga_36 hcall_5 hp_40 hbo_41 hp_42 hlg_43 hga_44 hgm_45 hga_46 hbo_47 hcall_6 hp_51 hp_52 hlg_53 hlg_54 hcall_7 hp_58 htr_59 hlg_60 hga_61 hga_62 hcall_8 hp_66 hlg_67 hga_68 hga_69 hcall_9 hp_73
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt30 := rt27
  let rt34 := rt33
  let rt37 := rt34
  let rt42 := rt40
  let rt44 := rt42
  let rt45 := rt44
  let rt47 := rt45
  let rt50 := rt47
  let rt53 := rt50
  let rt57 := rt55
  let rt59 := rt57
  let rt63 := rt61
  let rt65 := rt63
  let rt66 := rt65
  let rt68 := rt66
  let rt73 := rt71
  let rt74 := rt73
  let rt76 := rt74
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_add_L299_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt25 rt27 rt30 rt33 rt34 rt37 rt40 rt42 rt44 rt45 rt47 rt50 rt53 rt55 rt57 rt59 rt61 rt63 rt65 rt66 rt68 rt71 rt73 rt74 rt76 rt79 arg0 m2 .null call4 m7 .null arg1 call9 g11 call13 g15 g17 call19 g23 a26 m28 .null a31 call32 m35 .null a38 call39 res41 g43 a46 m48 .null a51 res52 call54 g56 g58 call60 g64 a67 a69 call70 g72 a75 a77 call78
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) hp_42 (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51 hp_52 (concrete_loadGlobal_of_read _ _ _ _ hlg_53) (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_58 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_59) (concrete_loadGlobal_of_read _ _ _ _ hlg_60) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_61) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_62) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_66 (concrete_loadGlobal_of_read _ _ _ _ hlg_67) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_68) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_69) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_73

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_discard_L345_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "remove" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_discard_L345_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_get_message_L380_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lookup" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_get_message_L380_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt18 : Rt) (rt20 : Rt) (rt22 : Rt) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (m10 : Val) (arg0 : Val) (a13 : Val) (m15 : Val) (arg1 : Val) (call17 : Val) (call19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_remove_L341_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "remove" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "path" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "join" (m10)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_path" (a13)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lookup" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a13, call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt18 rt20 rt22 g1 a4 g5 a8 m10 arg0 a13 m15 arg1 call17 call19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hlg_4 hga_5 hgm_6 hga_7 hgm_8 hcall_0 hp_12 hcall_1 hp_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_remove_L341_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt12 rt14 rt18 rt20 rt22 g1 a4 g5 a8 m10 .null arg0 a13 m15 .null arg1 call17 call19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_8 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_remove_folder_L518_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 k_8 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_remove_folder_L518_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_8 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt20 : Rt) (g1 : Val) (arg2 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (arg1 : Val) (call12 : Val) (m15 : Val) (a18 : Val) (call19 : Val) (res21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_set_info_L412_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteMethodRead (rt6) (arg0) "_lookup" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg1])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt13) (call12) "split" (m15)) →
    (ConcreteAttrRead2 (rt13) (arg0) "colon" (a18)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [a18])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteBinOp2 (rt20) 26 (call19) (Val.int 0) (res21)) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt20) (arg2) false) →
    (ConcreteCompare 88 (res21) (call12) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt6 rt13 rt20 g1 arg2 g3 call5 arg0 m10 arg1 call12 m15 a18 call19 res21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 hp_15 hgm_16 hga_17 hcall_2 hp_21 hbo_22 hp_23 htr_24 hcm_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt13
  let rt17 := rt14
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_Maildir_set_info_L412_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt17 rt20 rt22 rt24 rt25 g1 arg2 g3 call5 arg0 m10 .null arg1 call12 m15 .null a18 call19 res21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__ProxyFile_read1_L2021_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_read" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "read1" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt9 arg0 m2 arg1 a5 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__ProxyFile_read1_L2021_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 arg0 m2 .null arg1 a5 a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__ProxyFile_read_L2017_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_read" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "read" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt9 arg0 m2 arg1 a5 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__ProxyFile_read_L2017_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 arg0 m2 .null arg1 a5 a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt24 : Rt) (rt26 : Rt) (rt34 : Rt) (rt36 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (m18 : Val) (arg0 : Val) (m21 : Val) (call23 : Val) (call25 : Val) (m28 : Val) (m31 : Val) (call33 : Val) (call35 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDFMessage__explain_to_L1779_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MaildirMessage" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "_mboxMMDFMessage" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteMethodRead (rt14) (arg1) "set_flags" (m18)) →
    (ConcreteMethodRead (rt14) (arg0) "get_flags" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt14) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [call23])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteMethodRead (rt26) (arg1) "set_from" (m28)) →
    (ConcreteMethodRead (rt26) (arg0) "get_from" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [])) ([]) (rt26) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [call33])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt6 rt14 rt24 rt26 rt34 rt36 g1 arg1 g3 call5 g9 g11 call13 m18 arg0 m21 call23 call25 m28 m31 call33 call35 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hgm_16 hgm_17 hcall_2 hp_21 hcall_3 hp_25 hgm_26 hgm_27 hcall_4 hp_31 hcall_5 hp_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt27 := rt26
  let rt30 := rt27
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDFMessage__explain_to_L1779_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt24 rt26 rt27 rt30 rt34 rt36 g1 arg1 g3 call5 g9 g11 call13 m18 .null arg0 m21 .null call23 call25 m28 .null m31 .null call33 call35
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_35

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDFMessage_set_flags_L1748_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 k_3 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDFMessage_set_flags_L1748_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt22 : Rt) (rt34 : Rt) (rt46 : Rt) (rt48 : Rt) (rt53 : Rt) (rt62 : Rt) (rt73 : Rt) (rt82 : Rt) (rt89 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (g19 : Val) (call21 : Val) (g25 : Val) (g27 : Val) (a30 : Val) (a32 : Val) (call33 : Val) (g37 : Val) (a40 : Val) (g41 : Val) (a44 : Val) (call45 : Val) (call47 : Val) (m50 : Val) (call52 : Val) (res54 : Val) (arg0 : Val) (a57 : Val) (m59 : Val) (call61 : Val) (a64 : Val) (m66 : Val) (g68 : Val) (res70 : Val) (call72 : Val) (m75 : Val) (a78 : Val) (a80 : Val) (call81 : Val) (a84 : Val) (m86 : Val) (call88 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDF__install_message_L873_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "bytes" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "isinstance" (g17)) →
    (ConcreteGlobalRead (rt14) f "_mboxMMDFMessage" (g19)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg1, g19])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) false) →
    (ConcreteGlobalRead (rt22) f "isinstance" (g25)) →
    (ConcreteGlobalRead (rt22) f "email" (g27)) →
    (ConcreteAttrRead2 (rt22) (g27) "message" (a30)) →
    (ConcreteAttrRead2 (rt22) (a30) "Message" (a32)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [arg1, a32])) ([]) (rt22) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteTruthy (rt34) (call33) false) →
    (ConcreteGlobalRead (rt34) f "time" (g37)) →
    (ConcreteAttrRead2 (rt34) (g37) "asctime" (a40)) →
    (ConcreteGlobalRead (rt34) f "time" (g41)) →
    (ConcreteAttrRead2 (rt34) (g41) "gmtime" (a44)) →
    (ConcreteExtCall2 ext (a44) ((withSelf (.null) [])) ([]) (rt34) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteExtCall2 ext (a40) ((withSelf (.null) [call45])) ([]) (rt46) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteMethodRead (rt48) (call47) "encode" (m50)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [])) ([]) (rt48) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteBinOp2 (rt53) 0 (.bytes [70, 114, 111, 109, 32, 77, 65, 73, 76, 69, 82, 45, 68, 65, 69, 77, 79, 78, 32]) (call52) (res54)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt53) (arg0) "_file" (a57)) →
    (ConcreteMethodRead (rt53) (a57) "tell" (m59)) →
    (ConcreteExtCall2 ext (m59) ((withSelf (.null) [])) ([]) (rt53) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt62) (arg0) "_file" (a64)) →
    (ConcreteMethodRead (rt62) (a64) "write" (m66)) →
    (ConcreteGlobalRead (rt62) f "linesep" (g68)) →
    (ConcreteBinOp2 (rt62) 0 (res54) (g68) (res70)) →
    (ConcreteExtCall2 ext (m66) ((withSelf (.null) [res70])) ([]) (rt62) (rt73) (call72)) →
    (rt73.pendingExc = .null) →
    (ConcreteMethodRead (rt73) (arg0) "_dump_message" (m75)) →
    (ConcreteAttrRead2 (rt73) (arg0) "_file" (a78)) →
    (ConcreteAttrRead2 (rt73) (arg0) "_mangle_from_" (a80)) →
    (ConcreteExtCall2 ext (m75) ((withSelf (.null) [arg1, a78, a80])) ([]) (rt73) (rt82) (call81)) →
    (rt82.pendingExc = .null) →
    (ConcreteAttrRead2 (rt82) (arg0) "_file" (a84)) →
    (ConcreteMethodRead (rt82) (a84) "tell" (m86)) →
    (ConcreteExtCall2 ext (m86) ((withSelf (.null) [])) ([]) (rt82) (rt89) (call88)) →
    (rt89.pendingExc = .null) →
    (6 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 74) f none rt = .ok (.ref (rt89).heap.size) { { rt89 with heap := (rt89).heap.push (.tuple ([call61, call88] : List Val).toArray) } with pyRecursionRemaining := ({ rt89 with heap := (rt89).heap.push (.tuple ([call61, call88] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 rt14 rt22 rt34 rt46 rt48 rt53 rt62 rt73 rt82 rt89 g1 arg1 g3 call5 g9 g11 call13 g17 g19 call21 g25 g27 a30 a32 call33 g37 a40 g41 a44 call45 call47 m50 call52 res54 arg0 a57 m59 call61 a64 m66 g68 res70 call72 m75 a78 a80 call81 a84 m86 call88 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hlg_11 hcall_1 hp_15 htr_16 hlg_17 hlg_18 hcall_2 hp_22 htr_23 hlg_24 hlg_25 hga_26 hga_27 hcall_3 hp_31 htr_32 hlg_33 hga_34 hlg_35 hga_36 hcall_4 hp_40 hcall_5 hp_44 hgm_45 hcall_6 hp_49 hbo_50 hp_51 hga_52 hgm_53 hcall_7 hp_57 hp_58 hga_59 hgm_60 hlg_61 hbo_62 hcall_8 hp_66 hgm_67 hga_68 hga_69 hcall_9 hp_73 hga_74 hgm_75 hcall_10 hp_79 hp_80
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt26 := rt24
  let rt28 := rt26
  let rt29 := rt28
  let rt31 := rt29
  let rt36 := rt34
  let rt38 := rt36
  let rt39 := rt38
  let rt42 := rt39
  let rt43 := rt42
  let rt49 := rt48
  let rt55 := rt53
  let rt56 := rt55
  let rt58 := rt56
  let rt63 := rt62
  let rt65 := rt63
  let rt69 := rt65
  let rt71 := rt69
  let rt74 := rt73
  let rt77 := rt74
  let rt79 := rt77
  let rt83 := rt82
  let rt85 := rt83
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDF__install_message_L873_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt31 rt34 rt36 rt38 rt39 rt42 rt43 rt46 rt48 rt49 rt53 rt55 rt56 rt58 rt62 rt63 rt65 rt69 rt71 rt73 rt74 rt77 rt79 rt82 rt83 rt85 rt89 g1 arg1 g3 call5 g9 g11 call13 g17 g19 call21 g25 g27 a30 a32 call33 g37 a40 g41 a44 call45 call47 m50 .null call52 res54 arg0 a57 m59 .null call61 a64 m66 .null g68 res70 call72 m75 .null a78 a80 call81 a84 m86 .null call88
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_50) hp_51 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_53) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_57 hp_58 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_59) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_62) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_66 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_67) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_68) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_69) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_73 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_74) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_75) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_79 hp_80

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDF_get_message_L840_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lookup" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__mboxMMDF_get_message_L840_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__singlefileMailbox___len___L694_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lookup" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_toc" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt5 rt11 arg0 m2 call4 g6 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hlg_6 hga_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__singlefileMailbox___len___L694_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 arg0 m2 .null call4 g6 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt20 : Rt) (rt29 : Rt) (rt34 : Rt) (rt41 : Rt) (rt48 : Rt) (rt55 : Rt) (rt56 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (m24 : Val) (a27 : Val) (call28 : Val) (m31 : Val) (arg1 : Val) (call33 : Val) (m36 : Val) (a39 : Val) (call40 : Val) (a43 : Val) (m45 : Val) (call47 : Val) (a50 : Val) (m52 : Val) (call54 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__singlefileMailbox__append_message_L812_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "seek" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 0, Val.int 2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "_file" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "tell" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "len" (g15)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_toc" (a18)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [a18])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteCompare 88 (call19) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt20) (arg0) "_pre_message_hook" (m24)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_file" (a27)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [a27])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "_install_message" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [arg1])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt34) (arg0) "_post_message_hook" (m36)) →
    (ConcreteAttrRead2 (rt34) (arg0) "_file" (a39)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [a39])) ([]) (rt34) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteAttrRead2 (rt41) (arg0) "_file" (a43)) →
    (ConcreteMethodRead (rt41) (a43) "flush" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [])) ([]) (rt41) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteAttrRead2 (rt48) (arg0) "_file" (a50)) →
    (ConcreteMethodRead (rt48) (a50) "tell" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [])) ([]) (rt48) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteAttrWrite (rt55) (rt56) (arg0) "_file_length" (call54)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (call33) { rt56 with pyRecursionRemaining := (rt56).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt7 rt14 rt20 rt29 rt34 rt41 rt48 rt55 rt56 arg0 a2 m4 call6 a9 m11 call13 g15 a18 call19 m24 a27 call28 m31 arg1 call33 m36 a39 call40 a43 m45 call47 a50 m52 call54 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hga_8 hgm_9 hcall_1 hp_13 hp_14 hlg_15 hga_16 hcall_2 hp_20 hcm_21 hgm_22 hga_23 hcall_3 hp_27 hgm_28 hcall_4 hp_32 hp_33 hgm_34 hga_35 hcall_5 hp_39 hga_40 hgm_41 hcall_6 hp_45 hga_46 hgm_47 hcall_7 hp_51 hsa_52
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt16 := rt14
  let rt17 := rt16
  let rt21 := rt20
  let rt23 := rt21
  let rt26 := rt23
  let rt30 := rt29
  let rt35 := rt34
  let rt38 := rt35
  let rt42 := rt41
  let rt44 := rt42
  let rt49 := rt48
  let rt51 := rt49
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py__singlefileMailbox__append_message_L812_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt16 rt17 rt20 rt21 rt23 rt26 rt29 rt30 rt34 rt35 rt38 rt41 rt42 rt44 rt48 rt49 rt51 rt55 rt56 arg0 a2 m4 .null call6 a9 m11 .null call13 g15 a18 call19 m24 .null a27 call28 m31 .null arg1 call33 m36 .null a39 call40 a43 m45 .null call47 a50 m52 .null call54
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_45 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_51 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_52)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt26 : Rt) (rt37 : Rt) (rt45 : Rt) (rt47 : Rt) (rt49 : Rt) (rt50 : Rt) (rt56 : Rt) (rt57 : Rt) (rt64 : Rt) (rt65 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (m23 : Val) (call25 : Val) (m34 : Val) (call36 : Val) (g38 : Val) (g40 : Val) (g42 : Val) (call44 : Val) (call46 : Val) (call48 : Val) (g51 : Val) (a54 : Val) (call55 : Val) (a59 : Val) (m61 : Val) (call63 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_mbox__generate_toc_L920_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (1 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (a2) "seek" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 0])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "_file" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "tell" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "_file" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "readline" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt21) (call20) "startswith" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [.bytes [70, 114, 111, 109, 32]])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteTruthy (rt26) (call25) false) →
    (ConcreteTruthy (rt26) (call20) false) →
    (ConcreteTruthy (rt26) (.bool false) false) →
    (ConcreteMethodRead (rt26) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size) "append" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [call13])) ([]) (rt26) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteGlobalRead (rt37) f "dict" (g38)) →
    (ConcreteGlobalRead (rt37) f "enumerate" (g40)) →
    (ConcreteGlobalRead (rt37) f "zip" (g42)) →
    (ConcreteExtCall2 ext (g42) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size])) ([]) (rt37) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteExtCall2 ext (g40) ((withSelf (.null) [call44])) ([]) (rt45) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteExtCall2 ext (g38) ((withSelf (.null) [call46])) ([]) (rt47) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    (ConcreteAttrWrite (rt49) (rt50) (arg0) "_toc" (call48)) →
    (ConcreteGlobalRead (rt50) f "len" (g51)) →
    (ConcreteAttrRead2 (rt50) (arg0) "_toc" (a54)) →
    (ConcreteExtCall2 ext (g51) ((withSelf (.null) [a54])) ([]) (rt50) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteAttrWrite (rt56) (rt57) (arg0) "_next_key" (call55)) →
    (ConcreteAttrRead2 (rt57) (arg0) "_file" (a59)) →
    (ConcreteMethodRead (rt57) (a59) "tell" (m61)) →
    (ConcreteExtCall2 ext (m61) ((withSelf (.null) [])) ([]) (rt57) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteAttrWrite (rt64) (rt65) (arg0) "_file_length" (call63)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 65) f none rt = .ok (.none) { rt65 with pyRecursionRemaining := (rt65).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt7 rt14 rt21 rt26 rt37 rt45 rt47 rt49 rt50 rt56 rt57 rt64 rt65 arg0 a2 m4 call6 a9 m11 call13 a16 m18 call20 m23 call25 m34 call36 g38 g40 g42 call44 call46 call48 g51 a54 call55 a59 m61 call63 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hga_10 hgm_11 hcall_1 hp_15 hp_16 hga_17 hgm_18 hcall_2 hp_22 hp_23 hgm_24 hcall_3 hp_28 htr_29 htr_30 htr_31 hgm_32 hcall_4 hp_36 hlg_37 hlg_38 hlg_39 hcall_5 hp_43 hcall_6 hp_47 hcall_7 hp_51 hsa_52 hlg_53 hga_54 hcall_8 hp_58 hsa_59 hga_60 hgm_61 hcall_9 hp_65 hsa_66
  let rt1 := { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt17 := rt15
  let rt22 := rt21
  let rt28 := rt26
  let rt30 := rt28
  let rt32 := rt30
  let rt33 := rt32
  let rt39 := rt37
  let rt41 := rt39
  let rt43 := rt41
  let rt52 := rt50
  let rt53 := rt52
  let rt58 := rt57
  let rt60 := rt58
  have hw := (PyLean.Bytecode.Wave22aj.w22aj_Lib_mailbox_py_mbox__generate_toc_L920_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt26 rt28 rt30 rt32 rt33 rt37 rt39 rt41 rt43 rt45 rt47 rt49 rt50 rt52 rt53 rt56 rt57 rt58 rt60 rt64 rt65 arg0 a2 m4 .null call6 a9 m11 .null call13 a16 m18 .null call20 m23 .null call25 m34 .null call36 g38 g40 g42 call44 call46 call48 g51 a54 call55 a59 m61 .null call63
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_47 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_51 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_52) (concrete_loadGlobal_of_read _ _ _ _ hlg_53) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_54) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_58 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_59) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_60) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_61) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_65 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_66)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__PartialFile___init___L2105_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ProxyFile" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_start" (arg2)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_stop" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt7 rt8 rt9 g1 m4 arg0 arg1 arg2 call6 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hsa_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__PartialFile___init___L2105_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt9 g1 m4 .null arg0 arg1 arg2 call6 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__PartialFile__read_L2125_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stop" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pos" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (a2) (a4) (res5)) →
    (3 < f.fast.size) →
    (ConcreteCompare 58 (res5) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.bytes []) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt arg0 a2 a4 res5 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hbo_3 hp_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__PartialFile__read_L2125_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 arg0 a2 a4 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg2 : Val) (arg0 : Val) (a4 : Val) (g6 : Val) (m9 : Val) (arg1 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__PartialFile_seek_L2115_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg2) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_start" (a4)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_pos" (a4)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "_ProxyFile" (g6)) →
    (ConcreteMethodRead (rt5) (g6) "seek" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg0, arg1, Val.int 1])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt5 rt12 arg2 arg0 a4 g6 m9 arg1 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hga_4 hsa_5 hp_6 hlg_7 hgm_8 hcall_0 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__PartialFile_seek_L2115_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt8 rt12 arg2 arg0 a4 g6 m9 .null arg1 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_flush_L2090_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "flush" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_flush_L2090_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_readable_L2081_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "readable" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_readable_L2081_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_readline_L2025_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_read" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "readline" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt9 arg0 m2 arg1 a5 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_readline_L2025_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 arg0 m2 .null arg1 a5 a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (rt17 : Rt) (arg2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_seek_L2049_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg2) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "seek" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "_file" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "tell" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_pos" (call15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt9 rt16 rt17 arg2 arg0 a4 m6 arg1 call8 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hga_4 hgm_5 hcall_0 hp_9 hga_10 hgm_11 hcall_1 hp_15 hsa_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_seek_L2049_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt12 rt16 rt17 arg2 arg0 a4 m6 .null arg1 call8 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_seekable_L2087_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "seekable" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_seekable_L2087_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_writable_L2084_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "writable" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__ProxyFile_writable_L2084_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__sync_close_L2206_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_sync_flush" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteMethodRead (rt4) (arg0) "close" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt4 rt9 g1 arg0 call3 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mailbox_py__sync_close_L2206_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 g1 arg0 call3 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py_MimeTypes___init___L75_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "inited" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py_MimeTypes___init___L75_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py_MimeTypes__guess_file_type_L188_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteExtCall2Err ext (arg3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt2 arg3 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py_MimeTypes__guess_file_type_L188_wp.1) P (concreteOMExt2 P ext) f rt rt2 arg3 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2Err_methodParts hcall_0 _) (concreteExtCall2Err_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_err P ext ctx hcall_0)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py__main_L740_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_parse_args" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py__main_L740_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py_init_L413_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ((dictSetStr f.globals "inited" (.bool true) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_mimetypes_py_init_L413_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (rt21 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call4 : Val) (m11 : Val) (call13 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_find_head_package_L218_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "msgin" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [Val.int 4, .str "find_head_package", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteContains (rt5) (arg2) (.str ".") false) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt5) (arg1) false) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "import_module" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg2, arg2, arg1])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteMethodRead (rt14) (arg0) "msgout" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [Val.int 4, .str "find_head_package ->", .ref (rt14).heap.size])) ([]) ({ rt14 with heap := (rt14).heap.push (.tuple ([call13, .str ""] : List Val).toArray) }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.ref (rt21).heap.size) { { rt21 with heap := (rt21).heap.push (.tuple ([call13, .str ""] : List Val).toArray) } with pyRecursionRemaining := ({ rt21 with heap := (rt21).heap.push (.tuple ([call13, .str ""] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt5 rt14 rt21 arg0 m2 arg1 arg2 call4 m11 call13 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hct_8 hp_9 hp_10 htr_11 hp_12 hgm_13 hcall_1 hp_17 hp_18 htr_19 hgm_20 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_find_head_package_L218_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt14 rt16 rt17 rt21 arg0 m2 .null arg1 arg2 call4 m11 .null call13 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_8) hp_9 hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_import_hook_L172_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "msg" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_import_hook_L172_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_load_file_L165_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_load_file_L165_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt19 : Rt) (rt29 : Rt) (rt32 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call4 : Val) (g6 : Val) (m9 : Val) (call11 : Val) (m16 : Val) (call18 : Val) (g20 : Val) (g22 : Val) (a25 : Val) (a27 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_load_package_L455_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "msgin" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [Val.int 2, .str "load_package", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "replacePackageMap" (g6)) →
    (ConcreteMethodRead (rt5) (g6) "get" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg1])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt12) (call11) false) →
    (ConcreteMethodRead (rt12) (arg0) "add_module" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [arg1])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt19) f "isinstance" (g20)) →
    (ConcreteGlobalRead (rt19) f "importlib" (g22)) →
    (ConcreteAttrRead2 (rt19) (g22) "machinery" (a25)) →
    (ConcreteAttrRead2 (rt19) (a25) "NamespacePath" (a27)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [arg2, a27])) ([]) (rt19) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteTruthy (rt29) (call28) true) →
    (ConcreteAttrWrite (rt29) (rt32) (call18) "__path__" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call18) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt5 rt12 rt19 rt29 rt32 arg0 m2 arg1 arg2 call4 g6 m9 call11 m16 call18 g20 g22 a25 a27 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hlg_8 hgm_9 hcall_1 hp_13 hp_14 htr_15 hgm_16 hcall_2 hp_20 hp_21 hlg_22 hlg_23 hga_24 hga_25 hcall_3 hp_29 htr_30 hsa_31
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt14 := rt12
  let rt15 := rt14
  let rt21 := rt19
  let rt23 := rt21
  let rt24 := rt23
  let rt26 := rt24
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_load_package_L455_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt14 rt15 rt19 rt21 rt23 rt24 rt26 rt29 rt31 rt32 arg0 m2 .null arg1 arg2 call4 g6 m9 .null call11 m16 .null call18 g20 g22 a25 a27 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_msg_L138_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (a2)) →
    (ConcreteCompare 58 (arg1) (a2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P f rt k_2 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_msg_L138_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (res1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_msgin_L147_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res1)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (a4)) →
    (ConcreteCompare 58 (res1) (a4) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P f rt arg1 res1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hp_3 hga_4 hcm_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_msgin_L147_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg1 res1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (res1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_msgout_L153_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res1)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (a4)) →
    (ConcreteCompare 58 (res1) (a4) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P f rt arg1 res1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hp_3 hga_4 hcm_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_msgout_L153_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg1 res1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_replace_paths_in_code_L593_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_replace_paths_in_code_L593_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_8 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_report_L505_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "print" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 k_8 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_report_L505_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_8 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_scan_code_L407_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "scan_opcodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_ModuleFinder_scan_code_L407_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt22 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (g12 : Val) (a15 : Val) (a17 : Val) (m19 : Val) (arg0 : Val) (arg1 : Val) (call21 : Val) (a24 : Val) (g25 : Val) (a28 : Val) (a30 : Val) (g31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py__find_module_L45_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "importlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "machinery" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "PathFinder" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "invalidate_caches" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteGlobalRead (rt11) f "importlib" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "machinery" (a15)) →
    (ConcreteAttrRead2 (rt11) (a15) "PathFinder" (a17)) →
    (ConcreteMethodRead (rt11) (a17) "find_spec" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [arg0, arg1])) ([]) (rt11) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call21 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt22) (call21) "loader" (a24)) →
    (ConcreteGlobalRead (rt22) f "importlib" (g25)) →
    (ConcreteAttrRead2 (rt22) (g25) "machinery" (a28)) →
    (ConcreteAttrRead2 (rt22) (a28) "BuiltinImporter" (a30)) →
    (((((if pyIs (rt22) (a24) (a30) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteGlobalRead (rt22) f "_C_BUILTIN" (g31)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.ref ({ rt22 with heap := (rt22).heap.push (.tuple ([.str "", .str "", g31] : List Val).toArray) }).heap.size) { { { rt22 with heap := (rt22).heap.push (.tuple ([.str "", .str "", g31] : List Val).toArray) } with heap := ({ rt22 with heap := (rt22).heap.push (.tuple ([.str "", .str "", g31] : List Val).toArray) }).heap.push (.tuple ([.none, .none, .ref (rt22).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt22 with heap := (rt22).heap.push (.tuple ([.str "", .str "", g31] : List Val).toArray) } with heap := ({ rt22 with heap := (rt22).heap.push (.tuple ([.str "", .str "", g31] : List Val).toArray) }).heap.push (.tuple ([.none, .none, .ref (rt22).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt11 rt22 k_2 g1 a4 a6 m8 call10 g12 a15 a17 m19 arg0 arg1 call21 a24 g25 a28 a30 g31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hgm_5 hcall_0 hp_9 hlg_10 hga_11 hga_12 hgm_13 hcall_1 hp_17 hp_18 hp_19 hga_20 hlg_21 hga_22 hga_23 hp_24 hlg_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt18 := rt16
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt29 := rt27
  let rt32 := rt29
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py__find_module_L45_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt11 rt13 rt14 rt16 rt18 rt22 rt23 rt26 rt27 rt29 rt32 k_2 g1 a4 a6 m8 .null call10 g12 a15 a17 m19 .null arg0 arg1 call21 a24 g25 a28 a30 g31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_9 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_test_L617_code k_1 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "getopt" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt2 k_1 k_9 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_modulefinder_py_test_L617_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_9 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_PipeConnection__get_more_data_L369_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "getbuffer" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_PipeConnection__get_more_data_L369_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_PipeConnection__send_bytes_L295_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_send_ov" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_PipeConnection__send_bytes_L295_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (arg2 : Val) (arg0 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py__ConnectionBase___init___L125_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "__index__" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 18 (call4) (Val.int 0) (.bool false)) →
    (ConcreteTruthy (rt5) (arg2) true) →
    (ConcreteAttrWrite (rt5) (rt10) (arg0) "_handle" (call4)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_readable" (arg2)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_writable" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt5 rt10 rt11 rt12 arg1 m2 call4 arg2 arg0 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hcm_10 htr_11 hsa_12 hsa_13 hsa_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py__ConnectionBase___init___L125_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt11 rt12 arg1 m2 .null call4 arg2 arg0 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt14 : Rt) (rt35 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (arg1 : Val) (call13 : Val) (a16 : Val) (a20 : Val) (arg2 : Val) (arg3 : Val) (res25 : Val) (m28 : Val) (res30 : Val) (sl32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py__ConnectionBase_send_bytes_L193_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_check_writable" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "memoryview" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (call13) "itemsize" (a16)) →
    (ConcreteCompare 148 (a16) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt14) (call13) "nbytes" (a20)) →
    (5 < f.fast.size) →
    (ConcreteCompare 18 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteCompare 18 (a20) (arg2) (.bool false)) →
    ((arg3 : Val) = Val.none) →
    (ConcreteBinOp2 (rt14) 10 (a20) (arg2) (res25)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt14) (arg0) "_send_bytes" (m28)) →
    (ConcreteBinOp2 (rt14) 0 (arg2) (res25) (res30)) →
    (ConcreteGetItem ({ rt14 with heap := (rt14).heap.push (.slice (arg2) (res30) .none) }) (call13) (.ref (rt14).heap.size) (sl32)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [sl32])) ([]) ({ rt14 with heap := (rt14).heap.push (.slice (arg2) (res30) .none) }) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt5 rt10 rt14 rt35 arg0 m2 call4 m7 call9 g11 arg1 call13 a16 a20 arg2 arg3 res25 m28 res30 sl32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13 hlg_14 hcall_2 hp_18 hp_19 hga_20 hcm_21 hga_22 hp_23 hcm_24 hcm_25 hp_26 hbo_27 hp_28 hgm_29 hbo_30 hgi_31 hcall_3 hp_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  let rt26 := rt23
  let rt27 := rt26
  let rt31 := rt27
  let rt33 := { rt31 with heap := (rt31).heap.push (.slice (arg2) (res30) .none) }
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py__ConnectionBase_send_bytes_L193_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt15 rt17 rt19 rt21 rt23 rt26 rt27 rt31 rt33 rt35 arg0 m2 .null call4 m7 .null call9 g11 arg1 call13 a16 a20 arg2 arg3 res25 m28 .null res30 sl32 call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (a4 : Val) (g7 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py__validate_family_L91_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "platform" (a4)) →
    (ConcreteCompare 119 (a4) (.str "win32") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "platform" (a10)) →
    (ConcreteCompare 88 (a10) (.str "win32") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt g1 a4 g7 a10 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hcm_2 hlg_3 hga_4 hcm_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py__validate_family_L91_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt8 rt9 rt11 g1 a4 g7 a10
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_address_type_L103_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "tuple" (g5)) →
    (ConcreteCompare 88 (call3) (g5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.str "AF_INET") { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_address_type_L103_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 g1 arg0 call3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_6 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_arbitrary_address_L72_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "AF_INET") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (k_6) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P f rt k_6 arg0 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ak.w22ak_Lib_multiprocessing_connection_py_arbitrary_address_L72_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_6 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (call11 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Client_L544_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_validate_family" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 88 (arg1) (.str "AF_PIPE") (.bool false)) →
    (ConcreteGlobalRead (rt6) f "SocketClient" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt6 rt12 arg1 g3 call5 g9 arg0 call11 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hp_4 hlg_5 hcall_0 hp_9 hcm_10 hlg_11 hcall_1 hp_15 hp_16 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22al.w22al_Lib_multiprocessing_connection_py_Client_L544_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 arg1 g3 call5 g9 arg0 call11 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard162_bridge_count : Nat := 75
def shard162_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard162_bridge_thm : shard162_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-162"
    pyFile := "Lib/lzma.py"
    pyFns := ["libBridgesExt_shard_162"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (53 ok, 22 err; 28 pure, 47 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt162.lean"
    status := .proven
    prop := ``shard162_bridge_spec
    thm := some ``shard162_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt162
