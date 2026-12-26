import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22w
import PyLean.Bytecode.Wave22x
import PyLean.Bytecode.Wave22y

/-!
PyLean.Tier2.LibBridgesExt190 — Auto-generated ConcreteBridgeExt2 Shards (Shard 190, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt190

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt10 : Rt) (rt14 : Rt) (k_2 : Val) (mod1 : Val) (m4 : Val) (g6 : Val) (callkw9 : Val) (g11 : Val) (arg0 : Val) (call13 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_genericpath_py_commonprefix_L106_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "warn" (m4)) →
    (ConcreteGlobalRead (rt2) f "DeprecationWarning" (g6)) →
    (kwNames (k_2) (rt2) = .ok kw8 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "os.path.commonprefix() is deprecated. Use os.path.commonpath() for longest path prefix.", g6, Val.int 2])) (kw8) (rt2) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "_commonprefix" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt2 rt10 rt14 k_2 mod1 m4 g6 callkw9 g11 arg0 call13 kw8 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hgm_3 hlg_4 hp_5 hcall_0 hp_9 hlg_10 hcall_1 hp_14
  let rt3 := rt2
  let rt7 := rt3
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_genericpath_py_commonprefix_L106_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt12 rt14 k_2 mod1 m4 .null g6 callkw9 g11 arg0 call13 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getopt_py_do_shorts_L204_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteCompare 119 (arg1) (.str "") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg3] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg3] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt k_1 arg1 arg0 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getopt_py_do_shorts_L204_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_1 arg1 arg0 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getopt_py_short_has_arg_L220_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getopt_py_short_has_arg_L220_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_handle_erase_L322_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cursor_pos" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_handle_erase_L322_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (rt21 : Rt) (rt26 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (a18 : Val) (a20 : Val) (m23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_handle_erase_word_L345_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cursor_pos" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cursor_pos" (a4)) →
    (ConcreteCompare 148 (a4) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cursor_pos" (a8)) →
    (ConcreteCompare 148 (a8) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "password" (a14)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [a14])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt16) (arg0) "password" (a18)) →
    (ConcreteAttrRead2 (rt16) (arg0) "cursor_pos" (a20)) →
    (ConcreteDelItem ({ rt16 with heap := (rt16).heap.push (.slice (a20) (a2) (.none)) }) (rt21) (a18) (.ref (rt16).heap.size)) →
    (ConcreteMethodRead (rt21) (arg0) "refresh_display" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [call15])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt16 rt21 rt26 arg0 a2 a4 a8 g11 a14 call15 a18 a20 m23 call25 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hcm_4 hga_5 hcm_6 hlg_7 hga_8 hcall_0 hp_12 hp_13 hga_14 hga_15 hdi_16 hgm_17 hcall_1 hp_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_handle_erase_word_L345_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt12 rt13 rt16 rt17 rt19 rt21 rt22 rt26 arg0 a2 a4 a8 g11 a14 call15 a18 a20 m23 .null call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (rt16 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a8 : Val) (a10 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_handle_kill_forward_L339_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "password" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "password" (a8)) →
    (ConcreteAttrRead2 (rt6) (arg0) "cursor_pos" (a10)) →
    (ConcreteDelItem ({ rt6 with heap := (rt6).heap.push (.slice (a10) (.none) (.none)) }) (rt11) (a8) (.ref (rt6).heap.size)) →
    (ConcreteMethodRead (rt11) (arg0) "refresh_display" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [call5])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt6 rt11 rt16 g1 arg0 a4 call5 a8 a10 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hga_8 hga_9 hdi_10 hgm_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_handle_kill_forward_L339_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt12 rt16 g1 arg0 a4 call5 a8 a10 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (rt22 : Rt) (rt29 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val) (a11 : Val) (res12 : Val) (a16 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (m26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_insert_char_L293_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "password" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "insert" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cursor_pos" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a7, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "cursor_pos" (a11)) →
    (ConcreteBinOp2 (rt9) 13 (a11) (Val.int 1) (res12)) →
    (ConcreteAttrWrite (rt9) (rt14) (arg0) "cursor_pos" (res12)) →
    (ConcreteAttrRead2 (rt14) (arg0) "cursor_pos" (a16)) →
    (ConcreteGlobalRead (rt14) f "len" (g17)) →
    (ConcreteAttrRead2 (rt14) (arg0) "password" (a20)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [a20])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteCompare 18 (a16) (call21) (.bool true)) →
    (ConcreteMethodRead (rt22) (arg0) "refresh_display" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt9 rt14 rt22 rt29 arg0 a2 m4 a7 arg1 call8 a11 res12 a16 g17 a20 call21 m26 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 hga_9 hbo_10 hsa_11 hga_12 hlg_13 hga_14 hcall_1 hp_18 hcm_19 hgm_20 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt23 := rt22
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_insert_char_L293_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt10 rt13 rt14 rt15 rt18 rt19 rt22 rt23 rt25 rt29 arg0 a2 m4 .null a7 arg1 call8 a11 res12 a16 g17 a20 call21 m26 .null call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (m6 : Val) (call8 : Val) (m11 : Val) (call13 : Val) (m18 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_readline_L384_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cursor_pos" (a2)) →
    (ConcreteCompare 188 (a2) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "read" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [Val.int 1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt9) (arg0) "is_eol" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call8])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteMethodRead (rt14) (.str "") "join" (m18)) →
    (ConcreteAttrRead2 (rt14) (arg0) "password" (a21)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [a21])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt9 rt14 rt23 arg0 a2 arg1 m6 call8 m11 call13 m18 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hgm_4 hcall_0 hp_8 hp_9 hgm_10 hcall_1 hp_14 htr_15 hgm_16 hga_17 hcall_2 hp_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_readline_L384_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt14 rt16 rt17 rt20 rt23 arg0 a2 arg1 m6 .null call8 m11 .null call13 m18 .null a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt21 : Rt) (rt36 : Rt) (rt42 : Rt) (rt50 : Rt) (rt59 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (arg1 : Val) (a8 : Val) (m10 : Val) (res12 : Val) (res14 : Val) (res16 : Val) (res18 : Val) (call20 : Val) (a23 : Val) (m25 : Val) (a28 : Val) (a30 : Val) (g31 : Val) (a34 : Val) (call35 : Val) (res37 : Val) (res39 : Val) (call41 : Val) (a44 : Val) (g45 : Val) (a48 : Val) (call49 : Val) (a54 : Val) (m56 : Val) (call58 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_refresh_display_L279_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "prompt" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "stream" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "write" (m10)) →
    (ConcreteBinOp2 (rt6) 0 (call5) (arg1) (res12)) →
    (ConcreteBinOp2 (rt6) 5 (.str " ") (res12) (res14)) →
    (ConcreteBinOp2 (rt6) 0 (.str "\r") (res14) (res16)) →
    (ConcreteBinOp2 (rt6) 0 (res16) (.str "\r") (res18)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [res18])) ([]) (rt6) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrRead2 (rt21) (arg0) "stream" (a23)) →
    (ConcreteMethodRead (rt21) (a23) "write" (m25)) →
    (ConcreteAttrRead2 (rt21) (arg0) "prompt" (a28)) →
    (ConcreteAttrRead2 (rt21) (arg0) "echo_char" (a30)) →
    (ConcreteGlobalRead (rt21) f "len" (g31)) →
    (ConcreteAttrRead2 (rt21) (arg0) "password" (a34)) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [a34])) ([]) (rt21) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteBinOp2 (rt36) 5 (a30) (call35) (res37)) →
    (ConcreteBinOp2 (rt36) 0 (a28) (res37) (res39)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [res39])) ([]) (rt36) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteAttrRead2 (rt42) (arg0) "cursor_pos" (a44)) →
    (ConcreteGlobalRead (rt42) f "len" (g45)) →
    (ConcreteAttrRead2 (rt42) (arg0) "password" (a48)) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [a48])) ([]) (rt42) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteCompare 18 (a44) (call49) (.bool false)) →
    (ConcreteAttrRead2 (rt50) (arg0) "stream" (a54)) →
    (ConcreteMethodRead (rt50) (a54) "flush" (m56)) →
    (ConcreteExtCall2 ext (m56) ((withSelf (.null) [])) ([]) (rt50) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 55) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt6 rt21 rt36 rt42 rt50 rt59 g1 arg0 a4 call5 arg1 a8 m10 res12 res14 res16 res18 call20 a23 m25 a28 a30 g31 a34 call35 res37 res39 call41 a44 g45 a48 call49 a54 m56 call58 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hp_9 hp_10 hga_11 hgm_12 hbo_13 hbo_14 hbo_15 hbo_16 hcall_1 hp_20 hga_21 hgm_22 hga_23 hga_24 hlg_25 hga_26 hcall_2 hp_30 hbo_31 hbo_32 hcall_3 hp_36 hga_37 hlg_38 hga_39 hcall_4 hp_43 hcm_44 hga_45 hgm_46 hcall_5 hp_50
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt22 := rt21
  let rt24 := rt22
  let rt27 := rt24
  let rt29 := rt27
  let rt32 := rt29
  let rt33 := rt32
  let rt38 := rt36
  let rt40 := rt38
  let rt43 := rt42
  let rt46 := rt43
  let rt47 := rt46
  let rt51 := rt50
  let rt53 := rt51
  let rt55 := rt53
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__PasswordLineEditor_refresh_display_L279_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt13 rt15 rt17 rt19 rt21 rt22 rt24 rt27 rt29 rt32 rt33 rt36 rt38 rt40 rt42 rt43 rt46 rt47 rt50 rt51 rt53 rt55 rt59 g1 arg0 a4 call5 arg1 a8 m10 .null res12 res14 res16 res18 call20 a23 m25 .null a28 a30 g31 a34 call35 res37 res39 call41 a44 g45 a48 call49 a54 m56 .null call58
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_50

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt16 : Rt) (arg1 : Val) (arg2 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (arg3 : Val) (g13 : Val) (arg4 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__raw_input_L213_code)) →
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
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteTruthy (rt8) (arg3) true) →
    (ConcreteGlobalRead (rt8) f "_readline_with_echo_char" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg1, arg2, arg3, arg4, call7])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt8 rt16 arg1 arg2 g5 arg0 call7 arg3 g13 arg4 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 htr_5 htr_6 hlg_7 hcall_0 hp_11 hp_12 htr_13 htr_14 hlg_15 hcall_1 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_getpass_py__raw_input_L213_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 arg1 arg2 g5 arg0 call7 arg3 g13 arg4 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (k_5 : Val) (k_7 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_GNUTranslations__parse_L353_code k_1 k_3 k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "struct" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt2 k_1 k_3 k_5 k_7 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_GNUTranslations__parse_L353_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_3 k_5 k_7 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (arg2 : Val) (res3 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_GNUTranslations_pgettext_L465_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "CONTEXT" (a2)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) 6 (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res3)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) f "object" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt8) (arg0) "_catalog" (a10)) →
    (ConcreteMethodRead (rt8) (a10) "get" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [res3, call7])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (5 < f.fast.size) →
    (((((if pyIs (rt15) (call14) (call7) then 1 else 0) ^^^ 0) != 0)) = false) →
    (((((if pyIs (rt15) (call14) (call7) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt8 rt15 arg0 a2 arg1 arg2 res3 g5 call7 a10 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hbo_4 hp_5 hlg_6 hcall_0 hp_10 hp_11 hga_12 hgm_13 hcall_1 hp_17 hp_18 hp_19 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := { rt1 with heap := (rt1).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  let rt6 := rt4
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_GNUTranslations_pgettext_L465_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt11 rt15 arg0 a2 arg1 arg2 res3 g5 call7 a10 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 hp_19 hp_20

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py__expand_lang_L235_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "locale" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py__expand_lang_L235_wp.1) P (concreteOMExt2 P ext) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt14 : Rt) (rt19 : Rt) (rt25 : Rt) (k_14 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (m16 : Val) (call18 : Val) (g22 : Val) (call24 : Val) (g26 : Val) (arg1 : Val) (cv11 : String) (cv13 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py__parse_L119_code k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "next" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (call3) (.str "!") (.bool false)) →
    (ConcreteCompare 88 (call3) (.str "(") (.bool false)) →
    (ConcreteCompare 88 (call3) (.str "n") (.bool true)) →
    (ConcreteExtStr ext (.str "") (rt4) (rt12) (.str cv11)) →
    (ConcreteExtStr ext (call3) (rt12) (rt14) (.str cv13)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt14) (.str (String.join (([Val.str cv11, Val.str cv13] : List Val).map fun | Val.str sv => sv | _ => ""))) "startswith" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.str "not "])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteTruthy (rt19) (call18) false) →
    (ConcreteGlobalRead (rt19) f "next" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg0])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (3 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt25) f "_binary_ops" (g26)) →
    (ConcreteContains (rt25) (g26) (call24) false) →
    (ConcreteCompare 88 (Val.int 100) (arg1) (.bool false)) →
    (ConcreteCompare 88 (call24) (.str "?") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (.ref (rt25).heap.size) { { rt25 with heap := (rt25).heap.push (.tuple ([.str (String.join (([Val.str cv11, Val.str cv13] : List Val).map fun | Val.str sv => sv | _ => "")), call24] : List Val).toArray) } with pyRecursionRemaining := ({ rt25 with heap := (rt25).heap.push (.tuple ([.str (String.join (([Val.str cv11, Val.str cv13] : List Val).map fun | Val.str sv => sv | _ => "")), call24] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt4 rt12 rt14 rt19 rt25 k_14 g1 arg0 call3 m16 call18 g22 call24 g26 arg1 cv11 cv13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hcm_9 hcm_10 hcm_11 hst_12 hst_13 hp_14 hgm_15 hcall_1 hp_19 htr_20 hlg_21 hcall_2 hp_25 hp_26 hp_27 hlg_28 hct_29 hcm_30 hcm_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt15 := rt14
  let rt21 := rt19
  let rt23 := rt21
  let rt27 := rt25
  let rt29 := rt27
  let rt30 := rt29
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py__parse_L119_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt12 rt14 rt15 rt19 rt21 rt23 rt25 rt27 rt29 rt30 rt32 k_14 g1 arg0 call3 m16 .null call18 g22 call24 g26 arg1 cv11 cv13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_12) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_13) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_29) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_30) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_31)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_c2py_L199_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_c2py_L199_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_find_L492_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_default_localedir" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 k_5 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_find_L492_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_translation_L532_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    ((arg3 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "GNUTranslations" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_1 k_2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_gettext_py_translation_L532_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (arg2 : Val) (dv8 : Val) (m11 : Val) (call13 : Val) (fn16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_literal_selector_L414_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt3) (arg2) false) →
    (ConcreteTruthy (rt3) (arg2) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt9) (dv8) "selector" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg2])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (cellSet (Val.ref (rt2).heap.size) (call13) (rt14) = .ok () rt15) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt15 with heap := (rt15).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn16 rt17) →
    ((setFuncAttrBody 8 (.ref (rt15).heap.size) (fn16) : RM Unit) (rt17) = .ok () rt18) →
    ((setFuncAttrBody 1 (k_2) (fn16) : RM Unit) (rt18) = .ok () rt19) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (fn16) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 rt14 rt15 rt17 rt18 rt19 k_1 k_2 arg0 arg1 arg4 arg2 dv8 m11 call13 fn16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 htr_10 htr_11 hp_12 hp_13 hgm_14 hcall_0 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_literal_selector_L414_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt9 rt10 rt14 rt15 rt17 rt18 rt19 k_1 k_2 arg0 arg1 arg4 arg2 dv8 m11 .null call13 fn16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 hp_19 hp_20 hp_21 hp_22 hp_23

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt10 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt26 : Rt) (rt27 : Rt) (rt29 : Rt) (rt34 : Rt) (rt35 : Rt) (rt37 : Rt) (rt38 : Rt) (rt39 : Rt) (rt41 : Rt) (rt42 : Rt) (rt43 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (arg2 : Val) (dv9 : Val) (a12 : Val) (g13 : Val) (dv16 : Val) (arg1 : Val) (g23 : Val) (call25 : Val) (dv28 : Val) (m31 : Val) (call33 : Val) (fn36 : Val) (fn40 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_recursive_selector_L463_code k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg5)) } = rt3) →
    (5 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg6)) } = rt4) →
    (6 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg7)) } = rt5) →
    (7 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg8)) } = rt6) →
    (8 < f.fast.size) →
    (ConcreteTruthy (rt6) (arg2) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt6) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt10) (dv9) "recursive" (a12)) →
    (ConcreteGlobalRead (rt10) f "_no_recurse_symlinks" (g13)) →
    (cellSet (Val.ref (rt2).heap.size) (.bool (((if pyIs (rt10) (a12) (g13) then 1 else 0) ^^^ 1) != 0)) (rt10) = .ok () rt15) →
    (cellGet (Val.ref (rt2).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteTruthy (rt17) (dv16) false) →
    (ConcreteCompare 88 (arg1) (.str "**") (.bool true)) →
    (cellSet (Val.ref (rt3).heap.size) (.none) (rt17) = .ok () rt22) →
    (ConcreteGlobalRead (rt22) f "bool" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg2])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (cellSet (Val.ref (rt1).heap.size) (call25) (rt26) = .ok () rt27) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt27) = .ok dv28 rt29) →
    ((dv28 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt29) (dv28) "selector" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [arg2])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (cellSet (Val.ref (rt4).heap.size) (call33) (rt34) = .ok () rt35) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt35 with heap := (rt35).heap.push (.tuple ([Val.ref (rt3).heap.size, Val.ref (rt4).heap.size, Val.ref (rt5).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn36 rt37) →
    ((setFuncAttrBody 8 (.ref (rt35).heap.size) (fn36) : RM Unit) (rt37) = .ok () rt38) →
    ((setFuncAttrBody 1 (k_4) (fn36) : RM Unit) (rt38) = .ok () rt39) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt39 with heap := (rt39).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref (rt3).heap.size, Val.ref (rt4).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn40 rt41) →
    ((setFuncAttrBody 8 (.ref (rt39).heap.size) (fn40) : RM Unit) (rt41) = .ok () rt42) →
    (cellSet (Val.ref (rt5).heap.size) (fn40) (rt42) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (fn36) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt10 rt15 rt17 rt22 rt26 rt27 rt29 rt34 rt35 rt37 rt38 rt39 rt41 rt42 rt43 k_2 k_3 k_4 arg0 arg4 arg5 arg6 arg7 arg8 arg2 dv9 a12 g13 dv16 arg1 g23 call25 dv28 m31 call33 fn36 fn40 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 htr_20 hp_21 hp_22 hga_23 hlg_24 hp_25 hp_26 hp_27 htr_28 hcm_29 hp_30 hlg_31 hcall_0 hp_35 hp_36 hp_37 hp_38 hgm_39 hcall_1 hp_43 hp_44 hp_45 hp_46 hp_47 hp_48 hp_49 hp_50 hp_51
  let rt8 := rt6
  let rt11 := rt10
  let rt14 := rt11
  let rt19 := rt17
  let rt20 := rt19
  let rt24 := rt22
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_recursive_selector_L463_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 rt10 rt11 rt14 rt15 rt17 rt19 rt20 rt22 rt24 rt26 rt27 rt29 rt30 rt34 rt35 rt37 rt38 rt39 rt41 rt42 rt43 k_2 k_3 k_4 arg0 arg4 arg5 arg6 arg7 arg8 arg2 dv9 a12 g13 dv16 arg1 g23 call25 dv28 m31 .null call33 fn36 fn40
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) hp_21 hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) hp_25 hp_26 hp_27 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_35 hp_36 hp_37 hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_43 hp_44 hp_45 hp_46 hp_47 hp_48 hp_49 hp_50 hp_51

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt7 : Rt) (rt12 : Rt) (rt13 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (arg2 : Val) (dv6 : Val) (m9 : Val) (call11 : Val) (fn14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_special_selector_L402_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt3) (arg2) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt7) (dv6) "selector" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg2])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (cellSet (Val.ref (rt2).heap.size) (call11) (rt12) = .ok () rt13) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt13 with heap := (rt13).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn14 rt15) →
    ((setFuncAttrBody 8 (.ref (rt13).heap.size) (fn14) : RM Unit) (rt15) = .ok () rt16) →
    ((setFuncAttrBody 1 (k_2) (fn14) : RM Unit) (rt16) = .ok () rt17) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (fn14) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt1 rt2 rt3 rt7 rt12 rt13 rt15 rt16 rt17 k_1 k_2 arg0 arg1 arg4 arg2 dv6 m9 call11 fn14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 htr_10 hp_11 hp_12 hgm_13 hcall_0 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22
  let rt5 := rt3
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_special_selector_L402_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt8 rt12 rt13 rt15 rt16 rt17 k_1 k_2 arg0 arg1 arg4 arg2 dv6 m9 .null call11 fn14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 hp_18 hp_19 hp_20 hp_21 hp_22

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt7 : Rt) (rt11 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg1 : Val) (g8 : Val) (arg2 : Val) (call10 : Val) (dv13 : Val) (fn17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_wildcard_selector_L433_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg5)) } = rt3) →
    (5 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg6)) } = rt4) →
    (6 < f.fast.size) →
    (ConcreteCompare 88 (arg1) (.str "*") (.bool true)) →
    (cellSet (Val.ref (rt2).heap.size) (.none) (rt4) = .ok () rt7) →
    (ConcreteGlobalRead (rt7) f "bool" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [arg2])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (cellSet (Val.ref (rt1).heap.size) (call10) (rt11) = .ok () rt12) →
    (cellGet (Val.ref (rt1).heap.size) (rt12) = .ok dv13 rt14) →
    ((dv13 : Val) ≠ Val.null) →
    (ConcreteTruthy (rt14) (dv13) false) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt14 with heap := (rt14).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref (rt3).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn17 rt18) →
    ((setFuncAttrBody 8 (.ref (rt14).heap.size) (fn17) : RM Unit) (rt18) = .ok () rt19) →
    ((setFuncAttrBody 1 (k_3) (fn17) : RM Unit) (rt19) = .ok () rt20) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (fn17) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt7 rt11 rt12 rt14 rt18 rt19 rt20 k_2 k_3 arg0 arg4 arg5 arg6 arg1 g8 arg2 call10 dv13 fn17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hcm_14 hp_15 hlg_16 hcall_0 hp_20 hp_21 hp_22 hp_23 htr_24 hp_25 hp_26 hp_27 hp_28
  let rt5 := rt4
  let rt9 := rt7
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__GlobberBase_wildcard_selector_L433_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt11 rt12 rt14 rt16 rt18 rt19 rt20 k_2 k_3 arg0 arg4 arg5 arg6 arg1 g8 arg2 call10 dv13 fn17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 hp_21 hp_22 hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) hp_25 hp_26 hp_27 hp_28

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt20 : Rt) (rt22 : Rt) (rt24 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g15 : Val) (call17 : Val) (call19 : Val) (fn21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__StringGlobber_scandir_L544_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "scandir" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "list" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call13])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt20) = .ok fn21 rt22) →
    (((call17 : Val) == Val.null) = false) →
    (ConcreteExtCall2 ext (fn21) ((withSelf (call17) [])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt18 rt20 rt22 rt24 k_1 g1 a4 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 call17 call19 fn21 call23 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 hp_19 hcall_3 hp_23 hp_24 hp_25 hcall_4 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__StringGlobber_scandir_L544_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt12 rt14 rt16 rt18 rt20 rt22 rt24 k_1 g1 a4 arg0 call5 sm7 sself8 sm10 sself11 call13 g15 call17 call19 fn21 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 hp_24 hp_25 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt18 : Rt) (k_1 : Val) (k_2 : Val) (arg2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (arg0 : Val) (arg3 : Val) (arg1 : Val) (callkw10 : Val) (g12 : Val) (a15 : Val) (callkw17 : Val) (a20 : Val) (kw9 : List String) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__compile_pattern_L335_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "re" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "IGNORECASE" (a6)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "translate" (g7)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, arg3, .bool true, arg1])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "re" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "compile" (a15)) →
    (kwNames (k_2) (rt11) = .ok kw16 (rt11)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [callkw10, a6])) (kw16) (rt11) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrRead2 (rt18) (callkw17) "match" (a20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (a20) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt11 rt18 k_1 k_2 arg2 g3 a6 g7 arg0 arg3 arg1 callkw10 g12 a15 callkw17 a20 kw9 kw16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 hlg_5 hga_6 hp_7 hlg_8 hp_9 hcall_0 hp_13 hp_14 hlg_15 hga_16 hp_17 hcall_1 hp_21 hga_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__compile_pattern_L335_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt11 rt13 rt14 rt18 rt19 k_1 k_2 arg2 g3 a6 g7 arg0 arg3 arg1 callkw10 g12 a15 callkw17 a20 kw9 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt22 : Rt) (rt24 : Rt) (g1 : Val) (a4 : Val) (g5 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (call7 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (g19 : Val) (call21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__listdir_L198_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "contextlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "closing" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_iterdir" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "list" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [call17])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call21) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt8 rt10 rt13 rt16 rt18 rt22 rt24 g1 a4 g5 arg0 arg1 arg2 call7 call9 sm11 sself12 sm14 sself15 call17 g19 call21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hlg_5 hcall_0 hp_9 hcall_1 hp_13 hls_14 hls_15 hcall_2 hp_19 hp_20 hlg_21 hcall_3 hp_25 hcall_4 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py__listdir_L198_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt13 rt16 rt18 rt20 rt22 rt24 g1 a4 g5 arg0 arg1 arg2 call7 call9 sm11 sself12 sm14 sself15 call17 g19 call21 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt19 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (arg3 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (arg1 : Val) (arg2 : Val) (call11 : Val) (res13 : Val) (g15 : Val) (arg4 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py_iglob_L46_code k_3 k_4 k_5)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "audit" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "glob.glob", arg0, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "sys" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "audit" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [.str "glob.glob/2", arg0, arg3, arg1, arg2])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ((arg1 : Val) = Val.none) →
    (ConcreteBinOp2 (rt12) 26 (arg0) (k_3) (res13)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "_iglob" (g15)) →
    (kwNames (k_4) (rt12) = .ok kw17 (rt12)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0, res13, arg2, arg3, .bool false, arg4])) (kw17) (rt12) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt19) (arg0) true) →
    (ConcreteTruthy (rt19) (arg3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt6 rt12 rt19 k_3 k_4 k_5 g1 a4 arg0 arg3 call5 g7 a10 arg1 arg2 call11 res13 g15 arg4 callkw18 kw17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hcall_0 hp_10 hlg_11 hga_12 hcall_1 hp_16 hp_17 hbo_18 hp_19 hlg_20 hp_21 hcall_2 hp_25 hp_26 htr_27 htr_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt21 := rt19
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py_iglob_L46_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt16 rt19 rt21 rt23 k_3 k_4 k_5 g1 a4 arg0 arg3 call5 g7 a10 arg1 arg2 call11 res13 g15 arg4 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) hp_21 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py_translate_L279_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22w.w22w_Lib_glob_py_translate_L279_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (k_2 : Val) (cf2 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (g9 : Val) (dv11 : Val) (sup13 : Val) (sa15 : Val) (call17 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile___del___L468_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "WRITE" (g5)) →
    (ConcreteCompare 88 (a4) (g5) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g9)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv11 rt12) →
    ((dv11 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g9) ((if (29 &&& 2 != 0) || (g9 == .cls "super") then [dv11, arg0] else [])) ([]) (rt12) (rt14) (sup13)) →
    (ConcreteAttrRead2 (rt14) (sup13) "__del__" (sa15)) →
    (ConcreteExtCall2 ext (sa15) ((withSelf (.null) [])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt12 rt14 rt18 k_2 cf2 arg0 a4 g5 g9 dv11 sup13 sa15 call17 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hlg_5 hcm_6 hlg_7 hp_8 hp_9 hcall_0 hga_11 hcall_1 hp_15
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile___del___L468_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt18 k_2 cf2 arg0 a4 g5 g9 dv11 sup13 sa15 call17 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 hp_9 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt13 : Rt) (rt18 : Rt) (rt23 : Rt) (rt27 : Rt) (rt33 : Rt) (rt34 : Rt) (rt35 : Rt) (rt36 : Rt) (k_10 : Val) (k_11 : Val) (arg0 : Val) (arg2 : Val) (arg4 : Val) (arg1 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (g21 : Val) (g24 : Val) (call26 : Val) (g28 : Val) (a31 : Val) (call32 : Val) (a38 : Val) (g39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile___init___L160_code k_10 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "mode" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "fileobj" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_buffer" (.none)) →
    (ConcreteTruthy (rt3) (arg2) false) →
    (ConcreteTruthy (rt3) (arg2) false) →
    ((arg4 : Val) ≠ Val.none) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt3) f "os" (g8)) →
    (ConcreteAttrRead2 (rt3) (g8) "fspath" (a11)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [arg1])) ([]) (rt3) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (6 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt13) (arg2) "startswith" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "r"])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) true) →
    (ConcreteGlobalRead (rt18) f "READ" (g21)) →
    (ConcreteAttrWrite (rt18) (rt23) (arg0) "mode" (g21)) →
    (ConcreteGlobalRead (rt23) f "_GzipReader" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg4])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "io" (g28)) →
    (ConcreteAttrRead2 (rt27) (g28) "BufferedReader" (a31)) →
    (ConcreteExtCall2 ext (a31) ((withSelf (.null) [call26])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "_buffer" (call32)) →
    (ConcreteAttrWrite (rt34) (rt35) (arg0) "name" (call12)) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "fileobj" (arg4)) →
    (ConcreteAttrRead2 (rt36) (arg0) "mode" (a38)) →
    (ConcreteGlobalRead (rt36) f "WRITE" (g39)) →
    (ConcreteCompare 88 (a38) (g39) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 64) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt1 rt2 rt3 rt13 rt18 rt23 rt27 rt33 rt34 rt35 rt36 k_10 k_11 arg0 arg2 arg4 arg1 g8 a11 call12 m15 call17 g21 g24 call26 g28 a31 call32 a38 g39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6 htr_7 htr_8 hp_9 hp_10 hlg_11 hga_12 hcall_0 hp_16 hp_17 hp_18 hp_19 hgm_20 hcall_1 hp_24 htr_25 hlg_26 hsa_27 hlg_28 hcall_2 hp_32 hp_33 hlg_34 hga_35 hcall_3 hp_39 hsa_40 hsa_41 hsa_42 hga_43 hlg_44 hcm_45
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt14 := rt13
  let rt20 := rt18
  let rt22 := rt20
  let rt25 := rt23
  let rt29 := rt27
  let rt30 := rt29
  let rt37 := rt36
  let rt40 := rt37
  let rt41 := rt40
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile___init___L160_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt9 rt10 rt13 rt14 rt18 rt20 rt22 rt23 rt25 rt27 rt29 rt30 rt33 rt34 rt35 rt36 rt37 rt40 rt41 k_10 k_11 arg0 arg2 arg4 arg1 g8 a11 call12 m15 .null call17 g21 g24 call26 g28 a31 call32 a38 g39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 hp_18 hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32 hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_39 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_45)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt18 : Rt) (rt20 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (sl7 : Val) (res9 : Val) (res11 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (call19 : Val) (res21 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile___repr___L266_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "repr" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileobj" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGetItem ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 1) (.int (-1)) .none) }) (call5) (.ref (rt6).heap.size) (sl7)) →
    (ConcreteBinOp2 ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 1) (.int (-1)) .none) }) 0 (.str "<gzip ") (sl7) (res9)) →
    (ConcreteBinOp2 ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 1) (.int (-1)) .none) }) 0 (res9) (.str " ") (res11)) →
    (ConcreteGlobalRead ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 1) (.int (-1)) .none) }) f "hex" (g13)) →
    (ConcreteGlobalRead ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 1) (.int (-1)) .none) }) f "id" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0])) ([]) ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 1) (.int (-1)) .none) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteBinOp2 (rt20) 0 (res11) (call19) (res21)) →
    (ConcreteBinOp2 (rt20) 0 (res21) (.str ">") (res23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (res23) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt6 rt18 rt20 g1 arg0 a4 call5 sl7 res9 res11 g13 g15 call17 call19 res21 res23 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hgi_8 hbo_9 hbo_10 hlg_11 hlg_12 hcall_1 hp_16 hcall_2 hp_20 hbo_21 hbo_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := { rt6 with heap := (rt6).heap.push (.slice (Val.int 1) (.int (-1)) .none) }
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile___repr___L266_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 g1 arg0 a4 call5 sl7 res9 res11 g13 g15 call17 call19 res21 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile__check_read_L343_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "READ" (g3)) →
    (ConcreteCompare 119 (a2) (g3) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt arg0 a2 g3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile__check_read_L343_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt25 : Rt) (rt31 : Rt) (rt38 : Rt) (rt51 : Rt) (rt56 : Rt) (rt58 : Rt) (rt70 : Rt) (rt72 : Rt) (rt83 : Rt) (rt90 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (m20 : Val) (a23 : Val) (call24 : Val) (g26 : Val) (g28 : Val) (call30 : Val) (m35 : Val) (call37 : Val) (a44 : Val) (m46 : Val) (g48 : Val) (call50 : Val) (m53 : Val) (call55 : Val) (call57 : Val) (a60 : Val) (g63 : Val) (a66 : Val) (g67 : Val) (call69 : Val) (call71 : Val) (arg1 : Val) (g73 : Val) (a78 : Val) (m80 : Val) (call82 : Val) (a85 : Val) (m87 : Val) (call89 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile__write_gzip_header_L281_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileobj" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "write" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.bytes [31, 139]])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "fileobj" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "write" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.bytes [8]])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "os" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "path" (a18)) →
    (ConcreteMethodRead (rt14) (a18) "basename" (m20)) →
    (ConcreteAttrRead2 (rt14) (arg0) "name" (a23)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [a23])) ([]) (rt14) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt25) f "isinstance" (g26)) →
    (ConcreteGlobalRead (rt25) f "bytes" (g28)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [call24, g28])) ([]) (rt25) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteTruthy (rt31) (call30) true) →
    (ConcreteMethodRead (rt31) (call24) "endswith" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [.bytes [46, 103, 122]])) ([]) (rt31) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteTruthy (rt38) (call37) false) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt38) (call24) false) →
    (ConcreteAttrRead2 (rt38) (arg0) "fileobj" (a44)) →
    (ConcreteMethodRead (rt38) (a44) "write" (m46)) →
    (ConcreteGlobalRead (rt38) f "chr" (g48)) →
    (ConcreteExtCall2 ext (g48) ((withSelf (.null) [Val.int 0])) ([]) (rt38) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteMethodRead (rt51) (call50) "encode" (m53)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [.str "latin-1"])) ([]) (rt51) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [call55])) ([]) (rt56) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteAttrRead2 (rt58) (arg0) "_write_mtime" (a60)) →
    (4 < f.fast.size) →
    ((a60 : Val) ≠ Val.none) →
    (ConcreteCompare 58 (Val.int 0) (a60) (.bool false)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt58) f "write32u" (g63)) →
    (ConcreteAttrRead2 (rt58) (arg0) "fileobj" (a66)) →
    (ConcreteGlobalRead (rt58) f "int" (g67)) →
    (ConcreteExtCall2 ext (g67) ((withSelf (.null) [Val.int 0])) ([]) (rt58) (rt70) (call69)) →
    (rt70.pendingExc = .null) →
    (ConcreteExtCall2 ext (g63) ((withSelf (.null) [a66, call69])) ([]) (rt70) (rt72) (call71)) →
    (rt72.pendingExc = .null) →
    (ConcreteGlobalRead (rt72) f "_COMPRESS_LEVEL_BEST" (g73)) →
    (ConcreteCompare 88 (arg1) (g73) (.bool true)) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt72) (arg0) "fileobj" (a78)) →
    (ConcreteMethodRead (rt72) (a78) "write" (m80)) →
    (ConcreteExtCall2 ext (m80) ((withSelf (.null) [.bytes [2]])) ([]) (rt72) (rt83) (call82)) →
    (rt83.pendingExc = .null) →
    (ConcreteAttrRead2 (rt83) (arg0) "fileobj" (a85)) →
    (ConcreteMethodRead (rt83) (a85) "write" (m87)) →
    (ConcreteExtCall2 ext (m87) ((withSelf (.null) [.bytes [255]])) ([]) (rt83) (rt90) (call89)) →
    (rt90.pendingExc = .null) →
    (ConcreteTruthy (rt90) (call24) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 96) f none rt = .ok (.none) { rt90 with pyRecursionRemaining := (rt90).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt7 rt14 rt25 rt31 rt38 rt51 rt56 rt58 rt70 rt72 rt83 rt90 arg0 a2 m4 call6 a9 m11 call13 g15 a18 m20 a23 call24 g26 g28 call30 m35 call37 a44 m46 g48 call50 m53 call55 call57 a60 g63 a66 g67 call69 call71 arg1 g73 a78 m80 call82 a85 m87 call89 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hga_8 hgm_9 hcall_1 hp_13 hlg_14 hga_15 hgm_16 hga_17 hcall_2 hp_21 hp_22 hlg_23 hlg_24 hcall_3 hp_28 htr_29 hgm_30 hcall_4 hp_34 htr_35 hp_36 htr_37 hga_38 hgm_39 hlg_40 hcall_5 hp_44 hgm_45 hcall_6 hp_49 hcall_7 hp_53 hga_54 hp_55 hp_56 hcm_57 hp_58 hlg_59 hga_60 hlg_61 hcall_8 hp_65 hcall_9 hp_69 hlg_70 hcm_71 hp_72 hga_73 hgm_74 hcall_10 hp_78 hga_79 hgm_80 hcall_11 hp_84 htr_85
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt27 := rt25
  let rt29 := rt27
  let rt33 := rt31
  let rt34 := rt33
  let rt40 := rt38
  let rt42 := rt40
  let rt43 := rt42
  let rt45 := rt43
  let rt49 := rt45
  let rt52 := rt51
  let rt59 := rt58
  let rt61 := rt59
  let rt64 := rt61
  let rt65 := rt64
  let rt68 := rt65
  let rt74 := rt72
  let rt75 := rt74
  let rt77 := rt75
  let rt79 := rt77
  let rt84 := rt83
  let rt86 := rt84
  let rt92 := rt90
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile__write_gzip_header_L281_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt16 rt17 rt19 rt22 rt25 rt27 rt29 rt31 rt33 rt34 rt38 rt40 rt42 rt43 rt45 rt49 rt51 rt52 rt56 rt58 rt59 rt61 rt64 rt65 rt68 rt70 rt72 rt74 rt75 rt77 rt79 rt83 rt84 rt86 rt90 rt92 arg0 a2 m4 .null call6 a9 m11 .null call13 g15 a18 m20 .null a23 call24 g26 g28 call30 m35 .null call37 a44 m46 .null g48 call50 m53 .null call55 call57 a60 g63 a66 g67 call69 call71 arg1 g73 a78 m80 .null call82 a85 m87 .null call89
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_35) hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_53 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_54) hp_55 hp_56 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_57) hp_58 (concrete_loadGlobal_of_read _ _ _ _ hlg_59) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_65 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_69 (concrete_loadGlobal_of_read _ _ _ _ hlg_70) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_71) hp_72 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_73) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_74) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_78 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_79) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_80) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_84 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_85)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile__write_raw_L326_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteGlobalRead (rt8) f "len" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 148 (call13) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt8 rt14 g1 arg1 g3 g5 call7 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hcall_1 hp_13 hp_14 hcm_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile__write_raw_L326_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 g1 arg1 g3 g5 call7 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (g8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_flush_L409_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_not_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "mode" (a7)) →
    (ConcreteGlobalRead (rt5) f "WRITE" (g8)) →
    (ConcreteCompare 88 (a7) (g8) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 g8 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hlg_7 hcm_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_flush_L409_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 arg0 m2 .null call4 a7 g8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt19 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (arg1 : Val) (a14 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_read1_L354_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_not_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_check_read" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "read1"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_buffer" (a14)) →
    (ConcreteMethodRead (rt10) (a14) "read1" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [arg1])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt5 rt10 rt19 arg0 m2 call4 m7 call9 arg1 a14 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hcm_12 hga_13 hgm_14 hcall_2 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_read1_L354_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt13 rt15 rt19 arg0 m2 .null call4 m7 .null call9 arg1 a14 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a8 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_rewind_L425_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "READ" (g3)) →
    (ConcreteCompare 119 (a2) (g3) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_buffer" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "seek" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt13 arg0 a2 g3 a8 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_rewind_L425_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt13 arg0 a2 g3 a8 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a8 : Val) (g9 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_seek_L441_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "WRITE" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "READ" (g9)) →
    (ConcreteCompare 88 (a8) (g9) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "offset" (a14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (a14) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt arg0 a2 g3 a8 g9 a14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3 hga_4 hlg_5 hcm_6 hga_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_seek_L441_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt10 rt11 rt13 arg0 a2 g3 a8 g9 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (g8 : Val) (a13 : Val) (a15 : Val) (m17 : Val) (arg1 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_write_L315_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_not_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "mode" (a7)) →
    (ConcreteGlobalRead (rt5) f "WRITE" (g8)) →
    (ConcreteCompare 119 (a7) (g8) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "fileobj" (a13)) →
    ((a13 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt5) (arg0) "_buffer" (a15)) →
    (ConcreteMethodRead (rt5) (a15) "write" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg1])) ([]) (rt5) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt5 rt20 arg0 m2 call4 a7 g8 a13 a15 m17 arg1 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hlg_8 hcm_9 hga_10 hp_11 hga_12 hgm_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_GzipFile_write_L315_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt12 rt14 rt16 rt20 arg0 m2 .null call4 a7 g8 a13 a15 m17 .null arg1 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__GzipReader___init___L563_code k_0)) →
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
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt4 k_0 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__GzipReader___init___L563_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__GzipReader__read_eof_L634_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "struct" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__GzipReader__read_eof_L634_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_3 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__GzipReader_read_L581_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.bytes []) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt k_3 arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__GzipReader_read_L581_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 k_3 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt9 : Rt) (arg0 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__PaddedFile_seek_L116_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_read" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_buffer" (.none)) →
    (ConcreteAttrRead2 (rt2) (arg0) "file" (a4)) →
    (ConcreteMethodRead (rt2) (a4) "seek" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) (rt2) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt1 rt2 rt9 arg0 a4 m6 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hga_4 hgm_5 hcall_0 hp_9
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__PaddedFile_seek_L116_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt9 arg0 a4 m6 .null arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__WriteBufferStream___init___L131_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "weakref" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "ref" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "gzip_file" (call5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt6 rt7 g1 a4 arg1 call5 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__WriteBufferStream___init___L131_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 a4 arg1 call5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__read_exact_L476_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "read" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteCompare 18 (call8) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call4) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt5 rt9 arg0 m2 arg1 call4 g6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py__read_exact_L476_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 arg0 m2 .null arg1 call4 g6 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt17 : Rt) (rt21 : Rt) (k_1 : Val) (k_3 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (arg1 : Val) (callkw6 : Val) (arg2 : Val) (g10 : Val) (a13 : Val) (g14 : Val) (call16 : Val) (res18 : Val) (call20 : Val) (res22 : Val) (res24 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_compress_L660_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "zlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "compress" (a4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0, arg1, Val.int 31])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteCompare 58 (Val.int 0) (arg2) (.bool false)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "struct" (g10)) →
    (ConcreteAttrRead2 (rt7) (g10) "pack" (a13)) →
    (ConcreteGlobalRead (rt7) f "int" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [Val.int 0])) ([]) (rt7) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteBinOp2 (rt17) 26 (callkw6) (Val.int 8) (res18)) →
    (ConcreteExtCall2 ext (a13) ((withSelf (.null) [.str "<4sLBB", callkw6, call16, res18, Val.int 255])) ([]) (rt17) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt21) 26 (callkw6) (k_3) (res22)) →
    (ConcreteBinOp2 (rt21) 0 (call20) (res22) (res24)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (res24) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt7 rt17 rt21 k_1 k_3 g1 a4 arg0 arg1 callkw6 arg2 g10 a13 g14 call16 res18 call20 res22 res24 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hp_5 hcall_0 hp_9 hp_10 hp_11 hcm_12 hp_13 hlg_14 hga_15 hlg_16 hcall_1 hp_20 hbo_21 hcall_2 hp_25 hp_26 hbo_27 hbo_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt15 := rt12
  let rt19 := rt17
  let rt23 := rt21
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_compress_L660_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt11 rt12 rt15 rt17 rt19 rt21 rt23 rt25 k_1 k_3 g1 a4 arg0 arg1 callkw6 arg2 g10 a13 g14 call16 res18 call20 res22 res24 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt15 : Rt) (k_2 : Val) (k_5 : Val) (k_9 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_decompress_L679_code k_2 k_5 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (g1) "BytesIO" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_read_gzip_header" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call5])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ((call9 : Val) = Val.none) →
    (ConcreteMethodRead (rt10) (.bytes []) "join" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt6 rt10 rt15 k_2 k_5 k_9 g1 a4 arg0 call5 g7 call9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hlg_9 hcall_1 hp_13 hp_14 hgm_15 hcall_2 hp_19
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt2
  let rt8 := rt6
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_decompress_L679_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt15 k_2 k_5 k_9 g1 a4 arg0 call5 g7 call9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (k_7 : Val) (k_17 : Val) (k_19 : Val) (k_23 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_main_L704_code k_1 k_3 k_7 k_17 k_19 k_23)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "argparse" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt2 k_1 k_3 k_7 k_17 k_19 k_23 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_main_L704_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 k_3 k_7 k_17 k_19 k_23 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt21 : Rt) (rt27 : Rt) (arg1 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (arg0 : Val) (g12 : Val) (g14 : Val) (g16 : Val) (a19 : Val) (call20 : Val) (g24 : Val) (arg2 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_open_L33_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "t") true) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "b") false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "replace" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "t", .str ""])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "isinstance" (g10)) →
    (ConcreteGlobalRead (rt9) f "str" (g12)) →
    (ConcreteGlobalRead (rt9) f "bytes" (g14)) →
    (ConcreteGlobalRead (rt9) f "os" (g16)) →
    (ConcreteAttrRead2 (rt9) (g16) "PathLike" (a19)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0, .ref (rt9).heap.size])) ([]) ({ rt9 with heap := (rt9).heap.push (.tuple ([g12, g14, a19] : List Val).toArray) }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) true) →
    (ConcreteGlobalRead (rt21) f "GzipFile" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg0, call8, arg2])) ([]) (rt21) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteContains (rt27) (arg1) (.str "t") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt9 rt21 rt27 arg1 m6 call8 g10 arg0 g12 g14 g16 a19 call20 g24 arg2 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hct_3 hct_4 hgm_5 hcall_0 hp_9 hp_10 hlg_11 hlg_12 hlg_13 hlg_14 hga_15 hcall_1 hp_19 htr_20 hlg_21 hcall_2 hp_25 hp_26 hct_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt18 := rt17
  let rt23 := rt21
  let rt25 := rt23
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_gzip_py_open_L33_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt27 rt29 arg1 m6 .null call8 g10 arg0 g12 g14 g16 a19 call20 g24 arg2 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_27)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (k_22 : Val) (k_23 : Val) (k_24 : Val) (k_25 : Val) (k_26 : Val) (k_27 : Val) (k_28 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hashlib_py___get_builtin_constructor_L82_code k_22 k_23 k_24 k_25 k_26 k_27 k_28)) →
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
    (ConcreteGlobalRead (rt6) f "__builtin_constructor_cache" (g9)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt6) (g9) "get" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg0])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call14 : Val) ≠ Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt6 rt15 k_22 k_23 k_24 k_25 k_26 k_27 k_28 g1 arg0 g3 call5 g9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hp_9 hgm_10 hcall_1 hp_14 hp_15 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hashlib_py___get_builtin_constructor_L82_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 k_22 k_23 k_24 k_25 k_26 k_27 k_28 g1 arg0 g3 call5 g9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 hp_16

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt16 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hashlib_py___get_openssl_constructor_L132_code k_2)) →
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
    (ConcreteGlobalRead (rt6) f "__block_openssl_constructor" (g9)) →
    (ConcreteContains (rt6) (g9) (arg0) true) →
    (ConcreteGlobalRead (rt6) f "__get_builtin_constructor" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0])) ([]) (rt6) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt6 rt16 k_2 g1 arg0 g3 call5 g9 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hct_9 hlg_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hashlib_py___get_openssl_constructor_L132_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 k_2 g1 arg0 g3 call5 g9 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt14 : Rt) (rt24 : Rt) (rt26 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (call9 : Val) (g11 : Val) (arg0 : Val) (call13 : Val) (m18 : Val) (m21 : Val) (call23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hashlib_py_file_digest_L216_code)) →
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
    (ConcreteExtCall2 ext (arg1) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "hasattr" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, .str "getbuffer"])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteMethodRead (rt14) (call9) "update" (m18)) →
    (ConcreteMethodRead (rt14) (arg0) "getbuffer" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt14) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [call23])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call9) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt6 rt10 rt14 rt24 rt26 g1 arg1 g3 call5 call9 g11 arg0 call13 m18 m21 call23 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 htr_19 hgm_20 hgm_21 hcall_3 hp_25 hcall_4 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hashlib_py_file_digest_L216_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt24 rt26 g1 arg1 g3 call5 call9 g11 arg0 call13 m18 .null m21 .null call23 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt15 : Rt) (rt20 : Rt) (k_0 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (callkw6 : Val) (arg0 : Val) (a12 : Val) (a14 : Val) (a17 : Val) (a19 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py_HMAC__init_builtin_hmac_L133_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_hmac" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "new" (a4)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1, arg2, arg3])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_hmac" (callkw6)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_inner" (.none)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_outer" (.none)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_hmac" (a12)) →
    (ConcreteAttrRead2 (rt10) (a12) "digest_size" (a14)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "digest_size" (a14)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_hmac" (a17)) →
    (ConcreteAttrRead2 (rt15) (a17) "block_size" (a19)) →
    (ConcreteAttrWrite (rt15) (rt20) (arg0) "block_size" (a19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt7 rt8 rt9 rt10 rt15 rt20 k_0 g1 a4 arg1 arg2 arg3 callkw6 arg0 a12 a14 a17 a19 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hp_6 hcall_0 hp_10 hsa_11 hsa_12 hsa_13 hga_14 hga_15 hsa_16 hga_17 hga_18 hsa_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt15
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py_HMAC__init_builtin_hmac_L133_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt9 rt10 rt11 rt13 rt15 rt16 rt18 rt20 k_0 g1 a4 arg1 arg2 arg3 callkw6 arg0 a12 a14 a17 a19 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt16 : Rt) (rt17 : Rt) (rt22 : Rt) (rt30 : Rt) (rt34 : Rt) (rt37 : Rt) (rt42 : Rt) (rt54 : Rt) (rt56 : Rt) (rt68 : Rt) (rt70 : Rt) (g1 : Val) (arg3 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (arg0 : Val) (call12 : Val) (call15 : Val) (a19 : Val) (a21 : Val) (g23 : Val) (a26 : Val) (a28 : Val) (call29 : Val) (g31 : Val) (arg1 : Val) (call33 : Val) (m39 : Val) (call41 : Val) (a44 : Val) (m46 : Val) (m49 : Val) (g51 : Val) (call53 : Val) (call55 : Val) (a58 : Val) (m60 : Val) (m63 : Val) (g65 : Val) (call67 : Val) (call69 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py_HMAC__init_old_L139_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_digest_constructor" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_is_shake_constructor" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call3])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "_hmac" (.none)) →
    (ConcreteExtCall2 ext (call3) ((withSelf (.null) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_outer" (call12)) →
    (ConcreteExtCall2 ext (call3) ((withSelf (.null) [])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_inner" (call15)) →
    (ConcreteAttrRead2 (rt17) (arg0) "_inner" (a19)) →
    (ConcreteAttrRead2 (rt17) (a19) "digest_size" (a21)) →
    (ConcreteAttrWrite (rt17) (rt22) (arg0) "digest_size" (a21)) →
    (ConcreteGlobalRead (rt22) f "_select_blocksize" (g23)) →
    (ConcreteAttrRead2 (rt22) (arg0) "_inner" (a26)) →
    (ConcreteAttrRead2 (rt22) (arg0) "blocksize" (a28)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [a26, a28])) ([]) (rt22) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt30) f "len" (g31)) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [arg1])) ([]) (rt30) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteCompare 148 (call33) (call29) (.bool false)) →
    (ConcreteAttrWrite (rt34) (rt37) (arg0) "block_size" (call29)) →
    (ConcreteMethodRead (rt37) (arg1) "ljust" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [call29, .bytes [0]])) ([]) (rt37) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt42) (arg0) "_outer" (a44)) →
    (ConcreteMethodRead (rt42) (a44) "update" (m46)) →
    (ConcreteMethodRead (rt42) (call41) "translate" (m49)) →
    (ConcreteGlobalRead (rt42) f "trans_5C" (g51)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [g51])) ([]) (rt42) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [call53])) ([]) (rt54) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteAttrRead2 (rt56) (arg0) "_inner" (a58)) →
    (ConcreteMethodRead (rt56) (a58) "update" (m60)) →
    (ConcreteMethodRead (rt56) (call41) "translate" (m63)) →
    (ConcreteGlobalRead (rt56) f "trans_36" (g65)) →
    (ConcreteExtCall2 ext (m63) ((withSelf (.null) [g65])) ([]) (rt56) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    (ConcreteExtCall2 ext (m60) ((withSelf (.null) [call67])) ([]) (rt68) (rt70) (call69)) →
    (rt70.pendingExc = .null) →
    ((arg2 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 72) f none rt = .ok (.none) { rt70 with pyRecursionRemaining := (rt70).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt4 rt8 rt11 rt13 rt14 rt16 rt17 rt22 rt30 rt34 rt37 rt42 rt54 rt56 rt68 rt70 g1 arg3 call3 g5 call7 arg0 call12 call15 a19 a21 g23 a26 a28 call29 g31 arg1 call33 m39 call41 a44 m46 m49 g51 call53 call55 a58 m60 m63 g65 call67 call69 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 htr_15 hsa_16 hcall_2 hp_20 hsa_21 hcall_3 hp_25 hsa_26 hga_27 hga_28 hsa_29 hlg_30 hga_31 hga_32 hcall_4 hp_36 hp_37 hlg_38 hcall_5 hp_42 hcm_43 hsa_44 hgm_45 hcall_6 hp_49 hp_50 hga_51 hgm_52 hgm_53 hlg_54 hcall_7 hp_58 hcall_8 hp_62 hga_63 hgm_64 hgm_65 hlg_66 hcall_9 hp_70 hcall_10 hp_74 hp_75
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt18 := rt17
  let rt20 := rt18
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt32 := rt30
  let rt35 := rt34
  let rt38 := rt37
  let rt43 := rt42
  let rt45 := rt43
  let rt48 := rt45
  let rt52 := rt48
  let rt57 := rt56
  let rt59 := rt57
  let rt62 := rt59
  let rt66 := rt62
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py_HMAC__init_old_L139_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt14 rt16 rt17 rt18 rt20 rt22 rt24 rt25 rt27 rt30 rt32 rt34 rt35 rt37 rt38 rt42 rt43 rt45 rt48 rt52 rt54 rt56 rt57 rt59 rt62 rt66 rt68 rt70 g1 arg3 call3 g5 call7 arg0 call12 call15 a19 a21 g23 a26 a28 call29 g31 arg1 call33 m39 .null call41 a44 m46 .null m49 .null g51 call53 call55 a58 m60 .null m63 .null g65 call67 call69 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_43) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_44) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49 hp_50 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_53) (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_58 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_64) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_65) (concrete_loadGlobal_of_read _ _ _ _ hlg_66) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_70 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_74 hp_75

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt15 : Rt) (rt20 : Rt) (k_0 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (callkw6 : Val) (arg0 : Val) (a12 : Val) (a14 : Val) (a17 : Val) (a19 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py_HMAC__init_openssl_hmac_L125_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_hashopenssl" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "hmac_new" (a4)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1, arg2, arg3])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_hmac" (callkw6)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_inner" (.none)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_outer" (.none)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_hmac" (a12)) →
    (ConcreteAttrRead2 (rt10) (a12) "digest_size" (a14)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "digest_size" (a14)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_hmac" (a17)) →
    (ConcreteAttrRead2 (rt15) (a17) "block_size" (a19)) →
    (ConcreteAttrWrite (rt15) (rt20) (arg0) "block_size" (a19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt7 rt8 rt9 rt10 rt15 rt20 k_0 g1 a4 arg1 arg2 arg3 callkw6 arg0 a12 a14 a17 a19 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hp_6 hcall_0 hp_10 hsa_11 hsa_12 hsa_13 hga_14 hga_15 hsa_16 hga_17 hga_18 hsa_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt15
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py_HMAC__init_openssl_hmac_L125_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt9 rt10 rt11 rt13 rt15 rt16 rt18 rt20 k_0 g1 a4 arg1 arg2 arg3 callkw6 arg0 a12 a14 a17 a19 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt18 : Rt) (rt22 : Rt) (rt24 : Rt) (rt32 : Rt) (rt36 : Rt) (rt43 : Rt) (rt53 : Rt) (rt55 : Rt) (rt65 : Rt) (rt67 : Rt) (rt72 : Rt) (rt80 : Rt) (rt82 : Rt) (rt87 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (arg2 : Val) (call13 : Val) (g15 : Val) (call17 : Val) (call21 : Val) (call23 : Val) (g25 : Val) (g27 : Val) (a30 : Val) (call31 : Val) (g33 : Val) (call35 : Val) (m40 : Val) (call42 : Val) (m45 : Val) (m48 : Val) (g50 : Val) (call52 : Val) (call54 : Val) (m57 : Val) (m60 : Val) (g62 : Val) (call64 : Val) (call66 : Val) (m69 : Val) (arg1 : Val) (call71 : Val) (m74 : Val) (m77 : Val) (call79 : Val) (call81 : Val) (m84 : Val) (call86 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py__compute_digest_fallback_L276_code)) →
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
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteGlobalRead (rt8) f "_get_digest_constructor" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg2])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "_is_shake_constructor" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call13])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteExtCall2 ext (call13) ((withSelf (.null) [])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (call13) ((withSelf (.null) [])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "_select_blocksize" (g25)) →
    (ConcreteGlobalRead (rt24) f "HMAC" (g27)) →
    (ConcreteAttrRead2 (rt24) (g27) "blocksize" (a30)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [call21, a30])) ([]) (rt24) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt32) f "len" (g33)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [arg0])) ([]) (rt32) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteCompare 148 (call35) (call31) (.bool false)) →
    (ConcreteMethodRead (rt36) (arg0) "ljust" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [call31, .bytes [0]])) ([]) (rt36) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt43) (call21) "update" (m45)) →
    (ConcreteMethodRead (rt43) (call42) "translate" (m48)) →
    (ConcreteGlobalRead (rt43) f "trans_36" (g50)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [g50])) ([]) (rt43) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [call52])) ([]) (rt53) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteMethodRead (rt55) (call23) "update" (m57)) →
    (ConcreteMethodRead (rt55) (call42) "translate" (m60)) →
    (ConcreteGlobalRead (rt55) f "trans_5C" (g62)) →
    (ConcreteExtCall2 ext (m60) ((withSelf (.null) [g62])) ([]) (rt55) (rt65) (call64)) →
    (rt65.pendingExc = .null) →
    (ConcreteExtCall2 ext (m57) ((withSelf (.null) [call64])) ([]) (rt65) (rt67) (call66)) →
    (rt67.pendingExc = .null) →
    (ConcreteMethodRead (rt67) (call21) "update" (m69)) →
    (ConcreteExtCall2 ext (m69) ((withSelf (.null) [arg1])) ([]) (rt67) (rt72) (call71)) →
    (rt72.pendingExc = .null) →
    (ConcreteMethodRead (rt72) (call23) "update" (m74)) →
    (ConcreteMethodRead (rt72) (call21) "digest" (m77)) →
    (ConcreteExtCall2 ext (m77) ((withSelf (.null) [])) ([]) (rt72) (rt80) (call79)) →
    (rt80.pendingExc = .null) →
    (ConcreteExtCall2 ext (m74) ((withSelf (.null) [call79])) ([]) (rt80) (rt82) (call81)) →
    (rt82.pendingExc = .null) →
    (ConcreteMethodRead (rt82) (call23) "digest" (m84)) →
    (ConcreteExtCall2 ext (m84) ((withSelf (.null) [])) ([]) (rt82) (rt87) (call86)) →
    (rt87.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 77) f none rt = .ok (call86) { rt87 with pyRecursionRemaining := (rt87).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt8 rt14 rt18 rt22 rt24 rt32 rt36 rt43 rt53 rt55 rt65 rt67 rt72 rt80 rt82 rt87 g1 arg0 g3 g5 call7 g11 arg2 call13 g15 call17 call21 call23 g25 g27 a30 call31 g33 call35 m40 call42 m45 m48 g50 call52 call54 m57 m60 g62 call64 call66 m69 arg1 call71 m74 m77 call79 call81 m84 call86 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hlg_11 hcall_1 hp_15 hp_16 hlg_17 hcall_2 hp_21 htr_22 hcall_3 hp_26 hp_27 hcall_4 hp_31 hp_32 hlg_33 hlg_34 hga_35 hcall_5 hp_39 hp_40 hlg_41 hcall_6 hp_45 hcm_46 hgm_47 hcall_7 hp_51 hp_52 hgm_53 hgm_54 hlg_55 hcall_8 hp_59 hcall_9 hp_63 hgm_64 hgm_65 hlg_66 hcall_10 hp_70 hcall_11 hp_74 hgm_75 hcall_12 hp_79 hgm_80 hgm_81 hcall_13 hp_85 hcall_14 hp_89 hgm_90 hcall_15 hp_94
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt20 := rt18
  let rt26 := rt24
  let rt28 := rt26
  let rt29 := rt28
  let rt34 := rt32
  let rt37 := rt36
  let rt39 := rt37
  let rt44 := rt43
  let rt47 := rt44
  let rt51 := rt47
  let rt56 := rt55
  let rt59 := rt56
  let rt63 := rt59
  let rt68 := rt67
  let rt73 := rt72
  let rt76 := rt73
  let rt83 := rt82
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py__compute_digest_fallback_L276_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt34 rt36 rt37 rt39 rt43 rt44 rt47 rt51 rt53 rt55 rt56 rt59 rt63 rt65 rt67 rt68 rt72 rt73 rt76 rt80 rt82 rt83 rt87 g1 arg0 g3 g5 call7 g11 arg2 call13 g15 call17 call21 call23 g25 g27 a30 call31 g33 call35 m40 .null call42 m45 .null m48 .null g50 call52 call54 m57 .null m60 .null g62 call64 call66 m69 .null arg1 call71 m74 .null m77 .null call79 call81 m84 .null call86
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 hp_40 (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_45 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_51 hp_52 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_53) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_54) (concrete_loadGlobal_of_read _ _ _ _ hlg_55) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_59 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_63 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_64) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_65) (concrete_loadGlobal_of_read _ _ _ _ hlg_66) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_70 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_74 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_75) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_79 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_80) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_81) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_85 (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_89 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_90) (concreteExtCall2_methodParts hcall_15 _) (concreteExtCall2_isFunction hcall_15 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_15) hp_94

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt7 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (g2 : Val) (dv4 : Val) (call6 : Val) (dv10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py__get_digest_constructor_L39_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt1) f "callable" (g2)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv4 rt5) →
    ((dv4 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [dv4])) ([]) (rt5) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (dv10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt1 rt5 rt7 rt11 k_1 k_2 k_3 arg0 g2 dv4 call6 dv10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hp_4 hp_5 hcall_0 hp_9 htr_10 hp_11 hp_12
  let rt3 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py__get_digest_constructor_L39_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt11 k_1 k_2 k_3 arg0 g2 dv4 call6 dv10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 hp_12

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt13 : Rt) (rt18 : Rt) (k_4 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (mod7 : Val) (m10 : Val) (arg1 : Val) (fmt12 : Val) (g14 : Val) (arg2 : Val) (callkw17 : Val) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py__select_blocksize_L52_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "block_size"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) (rt4) (rt8) (mod7)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt8) (mod7) "warn" (m10)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) (rt8) (rt13) (fmt12)) →
    (ConcreteGlobalRead (rt13) f "RuntimeWarning" (g14)) →
    (kwNames (k_4) (rt13) = .ok kw16 (rt13)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str (String.join (([Val.str "No block_size attribute on given digest object; Assuming ", fmt12, Val.str "."] : List Val).map fun | Val.str sv => sv | _ => "")), g14, arg2])) (kw16) (rt13) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (arg1) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt4 rt8 rt13 rt18 k_4 g1 arg0 call3 mod7 m10 arg1 fmt12 g14 arg2 callkw17 kw16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 htr_8 him_9 hp_10 hgm_11 hp_12 hfm_13 hlg_14 hp_15 hcall_1 hp_19 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt9 := rt8
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_hmac_py__select_blocksize_L52_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt18 k_4 g1 arg0 call3 mod7 m10 .null arg1 fmt12 g14 arg2 callkw17 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_9 fr)) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) hp_12 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (res7 : Val) (a11 : Val) (a13 : Val) (a17 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_feed_L165_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pending_len" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteBinOp2 (rt6) 13 (a2) (call5) (res7)) →
    (ConcreteAttrWrite (rt6) (rt9) (arg0) "_pending_len" (res7)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_pending_len" (a11)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_parse_threshold" (a13)) →
    (ConcreteCompare 18 (a11) (a13) (.bool true)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_pending" (a17)) →
    (ConcreteMethodRead (rt9) (a17) "append" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [arg1])) ([]) (rt9) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt6 rt9 rt22 arg0 a2 g3 arg1 call5 res7 a11 a13 a17 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hcall_0 hp_7 hbo_8 hsa_9 hga_10 hga_11 hcm_12 hga_13 hgm_14 hcall_1 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt6
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_feed_L165_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt10 rt12 rt14 rt16 rt18 rt22 arg0 a2 g3 arg1 call5 res7 a11 a13 a17 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (rt27 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (g10 : Val) (m13 : Val) (res15 : Val) (call17 : Val) (arg2 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_parse_comment_L415_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "startswith" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "<!--", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    (ConcreteGlobalRead (rt7) f "commentabruptclose" (g10)) →
    (ConcreteMethodRead (rt7) (g10) "match" (m13)) →
    (ConcreteBinOp2 (rt7) 0 (arg1) (Val.int 4) (res15)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [a2, res15])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt18) (call17) true) →
    (ConcreteTruthy (rt18) (arg2) false) →
    (ConcreteMethodRead (rt18) (call17) "end" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [])) ([]) (rt18) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt7 rt18 rt27 arg0 a2 m4 arg1 call6 g10 m13 res15 call17 arg2 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hgm_5 hcall_0 hp_9 htr_10 hlg_11 hgm_12 hbo_13 hcall_1 hp_17 hp_18 htr_19 htr_20 hgm_21 hcall_2 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt11 := rt9
  let rt12 := rt11
  let rt16 := rt12
  let rt20 := rt18
  let rt22 := rt20
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_parse_comment_L415_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 rt12 rt16 rt18 rt20 rt22 rt23 rt27 arg0 a2 m4 .null arg1 call6 g10 m13 .null res15 call17 arg2 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (sl5 : Val) (res9 : Val) (sl11 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_parse_html_declaration_L390_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 2) (res3)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "<!") (.bool true)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (arg1) (Val.int 4) (res9)) →
    (ConcreteGetItem ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (arg1) (res9) .none) }) (a2) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.size) (sl11)) →
    (ConcreteCompare 88 (sl11) (.str "<!--") (.bool true)) →
    (ConcreteMethodRead ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (arg1) (res9) .none) }) (arg0) "parse_comment" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [arg1])) ([]) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (arg1) (res9) .none) }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt19 arg0 a2 arg1 res3 sl5 res9 sl11 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hbo_4 hgi_5 hcm_6 hbo_7 hgi_8 hcm_9 hgm_10 hcall_0 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (arg1) (res3) .none) }
  let rt7 := rt6
  let rt10 := rt7
  let rt12 := { rt10 with heap := (rt10).heap.push (.slice (arg1) (res9) .none) }
  let rt13 := rt12
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_parse_html_declaration_L390_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt12 rt13 rt15 rt19 arg0 a2 arg1 res3 sl5 res9 sl11 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt17 : Rt) (rt18 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (arg0 : Val) (arg2 : Val) (a9 : Val) (g12 : Val) (a15 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_set_cdata_mode_L209_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "lower" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "cdata_elem" (call4)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_escapable" (arg2)) →
    (ConcreteAttrRead2 (rt7) (arg0) "cdata_elem" (a9)) →
    (ConcreteCompare 88 (a9) (.str "plaintext") (.bool true)) →
    (ConcreteGlobalRead (rt7) f "re" (g12)) →
    (ConcreteAttrRead2 (rt7) (g12) "compile" (a15)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [.str "\\z"])) ([]) (rt7) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "interesting" (call16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt5 rt6 rt7 rt17 rt18 arg1 m2 call4 arg0 arg2 a9 g12 a15 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hsa_8 hsa_9 hga_10 hcm_11 hlg_12 hga_13 hcall_1 hp_17 hsa_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt8 := rt7
  let rt10 := rt8
  let rt13 := rt10
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py_HTMLParser_set_cdata_mode_L209_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt7 rt8 rt10 rt13 rt14 rt17 rt18 arg1 m2 .null call4 arg0 arg2 a9 g12 a15 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt16 : Rt) (k_3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py__replace_attr_charref_L93_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "group" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "startswith" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "&#"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteGlobalRead (rt10) f "unescape" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call4])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt5 rt10 rt16 k_3 arg0 m2 call4 m7 call9 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 htr_12 hlg_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22x.w22x_Lib_html_parser_py__replace_attr_charref_L93_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 k_3 arg0 m2 .null call4 m7 .null call9 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (m6 : Val) (arg1 : Val) (res8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (res19 : Val) (res21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_check_for_whole_start_tag_L506_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "locatetagend" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "match" (m6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 1) (res8)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a2, res8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt11) (call10) true) →
    (ConcreteMethodRead (rt11) (call10) "end" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt18) 10 (call17) (Val.int 1) (res19)) →
    (ConcreteBinOp2 (rt18) 26 (a2) (res19) (res21)) →
    (ConcreteCompare 119 (res21) (.str ">") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.int (-1)) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt11 rt18 arg0 a2 g3 m6 arg1 res8 call10 m15 call17 res19 res21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hlg_4 hgm_5 hbo_6 hcall_0 hp_10 hp_11 htr_12 hgm_13 hcall_1 hp_17 hp_18 hbo_19 hbo_20 hcm_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt20 := rt18
  let rt22 := rt20
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_check_for_whole_start_tag_L506_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt11 rt13 rt14 rt18 rt20 rt22 rt23 arg0 a2 g3 m6 .null arg1 res8 call10 m15 .null call17 res19 res21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (sl5 : Val) (m10 : Val) (res12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_bogus_comment_L432_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 2) (res3)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (k_3) (sl5) true) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) "find" (m10)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (arg1) (Val.int 2) (res12)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str ">", res12])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (call14) (.int (-1)) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.int (-1)) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt15 k_3 arg0 a2 arg1 res3 sl5 m10 res12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hbo_4 hgi_5 hct_6 hgm_7 hbo_8 hcall_0 hp_12 hp_13 hcm_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (arg1) (res3) .none) }
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt9
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_bogus_comment_L432_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt13 rt15 rt16 k_3 arg0 a2 arg1 res3 sl5 m10 .null res12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (sl5 : Val) (m10 : Val) (res12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_endtag_L516_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 2) (res3)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "</") (.bool true)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) "find" (m10)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (arg1) (Val.int 2) (res12)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str ">", res12])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteCompare 18 (call14) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.int (-1)) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt15 arg0 a2 arg1 res3 sl5 m10 res12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hbo_4 hgi_5 hcm_6 hgm_7 hbo_8 hcall_0 hp_12 hcm_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (arg1) (res3) .none) }
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt9
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_endtag_L516_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 rt13 rt15 rt16 arg0 a2 arg1 res3 sl5 m10 .null res12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (sl5 : Val) (g9 : Val) (m12 : Val) (res14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_pi_L444_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 2) (res3)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "<?") (.bool true)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) f "piclose" (g9)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (g9) "search" (m12)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (arg1) (Val.int 2) (res14)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a2, res14])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt17) (call16) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.int (-1)) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt17 arg0 a2 arg1 res3 sl5 g9 m12 res14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hbo_4 hgi_5 hcm_6 hlg_7 hgm_8 hbo_9 hcall_0 hp_13 hp_14 htr_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (arg1) (res3) .none) }
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt15 := rt11
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_pi_L444_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt11 rt15 rt17 rt19 arg0 a2 arg1 res3 sl5 g9 m12 .null res14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (k_2 : Val) (k_8 : Val) (k_9 : Val) (arg0 : Val) (m3 : Val) (arg1 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_starttag_L456_code k_2 k_8 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_HTMLParser__starttag_text" (.none)) →
    (ConcreteMethodRead (rt1) (arg0) "check_for_whole_start_tag" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [arg1])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 18 (call5) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt1 rt6 k_2 k_8 k_9 arg0 m3 arg1 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hgm_3 hcall_0 hp_7 hp_8 hcm_9
  let rt2 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_html_parser_py_HTMLParser_parse_starttag_L456_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 k_2 k_8 k_9 arg0 m3 .null arg1 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_12 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection__send_request_L1400_code k_0 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "frozenset" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 k_0 k_12 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection__send_request_L1400_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_12 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_10 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection__tunnel_L1005_code k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_contains_disallowed_url_pchar_re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 k_10 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection__tunnel_L1005_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_10 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt15 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (g7 : Val) (m11 : Val) (arg1 : Val) (arg2 : Val) (callkw14 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_endheaders_L1382_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_HTTPConnection__state" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CS_REQ_STARTED" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CS_REQ_SENT" (g7)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "_HTTPConnection__state" (g7)) →
    (ConcreteMethodRead (rt9) (arg0) "_send_output" (m11)) →
    (kwNames (k_1) (rt9) = .ok kw13 (rt9)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1, arg2])) (kw13) (rt9) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt9 rt15 k_1 arg0 a2 g3 g7 m11 arg1 arg2 callkw14 kw13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hlg_4 hcm_5 hlg_6 hsa_7 hgm_8 hp_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_endheaders_L1382_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt10 rt15 k_1 arg0 a2 g3 g7 m11 .null arg1 arg2 callkw14 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt28 : Rt) (rt35 : Rt) (rt44 : Rt) (rt49 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (g7 : Val) (a12 : Val) (a16 : Val) (m20 : Val) (a23 : Val) (a25 : Val) (callkw27 : Val) (a30 : Val) (m32 : Val) (call34 : Val) (a37 : Val) (g38 : Val) (g42 : Val) (a46 : Val) (kw26 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_getresponse_L1446_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_HTTPConnection__response" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_HTTPConnection__state" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CS_REQ_SENT" (g7)) →
    (ConcreteCompare 119 (a6) (g7) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_HTTPConnection__response" (a12)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a12) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debuglevel" (a16)) →
    (ConcreteCompare 148 (a16) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "response_class" (m20)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sock" (a23)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_method" (a25)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw26 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [a23, a25])) (kw26) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt28) (callkw27)) →
    (rt28.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt28) (arg0) "max_response_headers" (a30)) →
    ((a30 : Val) = Val.none) →
    (ConcreteMethodRead (rt28) (callkw27) "begin" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt28) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrRead2 (rt35) (callkw27) "will_close" (a37)) →
    (ConcreteGlobalRead (rt35) f "_UNKNOWN" (g38)) →
    (ConcreteCompare 119 (a37) (g38) (.bool true)) →
    (ConcreteGlobalRead (rt35) f "_CS_IDLE" (g42)) →
    (ConcreteAttrWrite (rt35) (rt44) (arg0) "_HTTPConnection__state" (g42)) →
    (ConcreteAttrRead2 (rt44) (callkw27) "will_close" (a46)) →
    (ConcreteTruthy (rt44) (a46) false) →
    (ConcreteAttrWrite (rt44) (rt49) (arg0) "_HTTPConnection__response" (callkw27)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 55) f none rt = .ok (callkw27) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt28 rt35 rt44 rt49 k_1 k_2 arg0 a2 a6 g7 a12 a16 m20 a23 a25 callkw27 a30 m32 call34 a37 g38 g42 a46 kw26 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hlg_4 hcm_5 hga_6 htr_7 hga_8 hcm_9 hgm_10 hga_11 hga_12 hp_13 hcall_0 hp_17 hp_18 hga_19 hp_20 hgm_21 hcall_1 hp_25 hga_26 hlg_27 hcm_28 hlg_29 hsa_30 hga_31 htr_32 hsa_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt22 := rt19
  let rt24 := rt22
  let rt29 := rt28
  let rt31 := rt29
  let rt36 := rt35
  let rt39 := rt36
  let rt40 := rt39
  let rt43 := rt40
  let rt45 := rt44
  let rt48 := rt45
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_getresponse_L1446_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt14 rt15 rt17 rt19 rt22 rt24 rt28 rt29 rt31 rt35 rt36 rt39 rt40 rt43 rt44 rt45 rt48 rt49 k_1 k_2 arg0 a2 a6 g7 a12 a16 m20 .null a23 a25 callkw27 a30 m32 .null call34 a37 g38 g42 a46 kw26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_putheader_L1354_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_HTTPConnection__state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_putheader_L1354_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt18 : Rt) (rt19 : Rt) (rt26 : Rt) (rt28 : Rt) (rt30 : Rt) (rt34 : Rt) (rt42 : Rt) (rt44 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (g7 : Val) (g11 : Val) (m15 : Val) (arg1 : Val) (call17 : Val) (arg2 : Val) (m23 : Val) (call25 : Val) (a32 : Val) (m36 : Val) (m39 : Val) (call41 : Val) (call43 : Val) (a46 : Val) (cv27 : String) (cv29 : String) (cv33 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_putrequest_L1198_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_HTTPConnection__response" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_HTTPConnection__state" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CS_IDLE" (g7)) →
    (ConcreteCompare 88 (a6) (g7) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CS_REQ_STARTED" (g11)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (arg0) "_HTTPConnection__state" (g11)) →
    (ConcreteMethodRead (rt13) (arg0) "_validate_method" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg1])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_method" (arg1)) →
    (ConcreteTruthy (rt19) (arg2) true) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt19) (arg0) "_validate_path" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg2])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtStr ext (arg1) (rt26) (rt28) (.str cv27)) →
    (ConcreteExtStr ext (arg2) (rt28) (rt30) (.str cv29)) →
    (ConcreteAttrRead2 (rt30) (arg0) "_http_vsn_str" (a32)) →
    (ConcreteExtStr ext (a32) (rt30) (rt34) (.str cv33)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt34) (arg0) "_output" (m36)) →
    (ConcreteMethodRead (rt34) (arg0) "_encode_request" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [.str (String.join (([Val.str cv27, Val.str " ", Val.str cv29, Val.str " ", Val.str cv33] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt34) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [call41])) ([]) (rt42) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteAttrRead2 (rt44) (arg0) "_http_vsn" (a46)) →
    (ConcreteCompare 88 (a46) (Val.int 11) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 61) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt13 rt18 rt19 rt26 rt28 rt30 rt34 rt42 rt44 arg0 a2 a6 g7 g11 m15 arg1 call17 arg2 m23 call25 a32 m36 m39 call41 call43 a46 cv27 cv29 cv33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hga_5 hlg_6 hcm_7 hlg_8 hsa_9 hgm_10 hcall_0 hp_14 hsa_15 htr_16 hp_17 hgm_18 hcall_1 hp_22 hst_23 hst_24 hga_25 hst_26 hp_27 hgm_28 hgm_29 hcall_2 hp_33 hcall_3 hp_37 hga_38 hcm_39
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt13
  let rt21 := rt19
  let rt22 := rt21
  let rt31 := rt30
  let rt35 := rt34
  let rt38 := rt35
  let rt45 := rt44
  let rt47 := rt45
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_putrequest_L1198_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt14 rt18 rt19 rt21 rt22 rt26 rt28 rt30 rt31 rt34 rt35 rt38 rt42 rt44 rt45 rt47 arg0 a2 a6 g7 g11 m15 .null arg1 call17 arg2 m23 .null call25 a32 m36 .null m39 .null call41 call43 a46 cv27 cv29 cv33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_23) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_26) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_33 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_39)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt18 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g7 : Val) (arg1 : Val) (call9 : Val) (g13 : Val) (a16 : Val) (call17 : Val) (a20 : Val) (m22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_send_L1089_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sock" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debuglevel" (a4)) →
    (ConcreteCompare 148 (a4) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1, .str "read"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteGlobalRead (rt10) f "sys" (g13)) →
    (ConcreteAttrRead2 (rt10) (g13) "audit" (a16)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [.str "http.client.send", arg0, arg1])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrRead2 (rt18) (arg0) "sock" (a20)) →
    (ConcreteMethodRead (rt18) (a20) "sendall" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [arg1])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt10 rt18 rt25 arg0 a2 a4 g7 arg1 call9 g13 a16 call17 a20 m22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hcm_5 hlg_6 hcall_0 hp_10 htr_11 hlg_12 hga_13 hcall_1 hp_17 hga_18 hgm_19 hcall_2 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt19 := rt18
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_send_L1089_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt25 arg0 a2 a4 g7 arg1 call9 g13 a16 call17 a20 m22 .null call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_set_tunnel_L941_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "sock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPConnection_set_tunnel_L941_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPResponse__check_close_L420_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "headers" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "connection"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "version" (a9)) →
    (ConcreteCompare 88 (a9) (Val.int 11) (.bool true)) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.bool false) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hcm_9 htr_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave22y.w22y_Lib_http_client_py_HTTPResponse__check_close_L420_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt13 arg0 a2 m4 .null call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard190_bridge_count : Nat := 75
def shard190_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard190_bridge_thm : shard190_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-190"
    pyFile := "Lib/genericpath.py"
    pyFns := ["libBridgesExt_shard_190"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (61 ok, 14 err; 16 pure, 59 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt190.lean"
    status := .proven
    prop := ``shard190_bridge_spec
    thm := some ``shard190_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt190
