import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave17bl
import PyLean.Bytecode.Wave17bm
import PyLean.Bytecode.Wave17bn
import PyLean.Bytecode.Wave17bo
import PyLean.Bytecode.Wave17c

/-!
PyLean.Tier2.LibBridgesExt38 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 38, 68 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt38

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (res3 : Val) (g5 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "options" (a2)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((a2)) ((.str "initialcolor")) (res3)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g7)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [res3, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt10 arg0 a2 res3 g5 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hp_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 arg0 a2 res3 g5 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (k_2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt k_2 arg2 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_wp.2.1) P (concreteOM P) f rt rt2 k_2 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_4 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_dnd_py_Icon_attach_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canvas" (a2)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canvas" (a4)) →
    (a4 = .none) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 14) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt k_2 k_4 arg1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hp_5 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_dnd_py_Icon_attach_wp.2.2.1) P (concreteOM P) f rt rt1 rt3 k_2 k_4 arg1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_4) hp_5 hp_6

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (rt25 : Rt) (rt34 : Rt) (k_5 : Val) (k_6 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (g17 : Val) (a20 : Val) (m22 : Val) (call24 : Val) (a29 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_code k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_selection" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "os" (g6)) →
    (ConcreteAttrRead (rt5) (g6) "path" (a9)) →
    (ConcreteMethodRead (rt5) (a9) "exists" (m11)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [call4])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteGlobalRead (rt14) f "os" (g17)) →
    (ConcreteAttrRead (rt14) (g17) "path" (a20)) →
    (ConcreteMethodRead (rt14) (a20) "isdir" (m22)) →
    (ConcreteExtCall ext (m22) ((withSelf (.null) [call4])) ([]) (rt14) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteTruthy (rt25) (call24) true) →
    (ConcreteAttrRead (rt25) (arg0) "master" (a29)) →
    (ConcreteMethodRead (rt25) (a29) "bell" (m31)) →
    (ConcreteExtCall ext (m31) ((withSelf (.null) [])) ([]) (rt25) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 29) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt5 rt14 rt25 rt34 k_5 k_6 arg0 m2 call4 g6 a9 m11 call13 g17 a20 m22 call24 a29 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hlg_7 hga_8 hgm_9 hcall_1 hp_13 htr_14 hlg_15 hga_16 hgm_17 hcall_2 hp_21 htr_22 hga_23 hgm_24 hcall_3 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt10 := rt8
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt21 := rt19
  let rt27 := rt25
  let rt28 := rt27
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt10 rt14 rt16 rt18 rt19 rt21 rt25 rt27 rt28 rt30 rt34 k_5 k_6 arg0 m2 .null call4 g6 a9 m11 .null call13 g17 a20 m22 .null call24 a29 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_28

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_font_py_Font___del___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "delete_font" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_font_py_Font___del___wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt13 : Rt) (rt21 : Rt) (rt28 : Rt) (rt36 : Rt) (rt43 : Rt) (rt50 : Rt) (rt55 : Rt) (k_2 : Val) (k_3 : Val) (k_5 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (callkw12 : Val) (m15 : Val) (g17 : Val) (callkw20 : Val) (g22 : Val) (a25 : Val) (callkw27 : Val) (m30 : Val) (g32 : Val) (callkw35 : Val) (m38 : Val) (a41 : Val) (call42 : Val) (m45 : Val) (a48 : Val) (call49 : Val) (m52 : Val) (call54 : Val) (kw11 : List String) (kw19 : List String) (kw26 : List String) (kw34 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_code k_2 k_3 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Frame" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "Button" (g5)) →
    (ConcreteAttrRead (rt4) (arg0) "ok" (a8)) →
    (ConcreteGlobalRead (rt4) f "ACTIVE" (g9)) →
    (kwNames (k_2) (rt4) = .ok kw11 (rt4)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [call3, .str "OK", Val.int 10, a8, g9])) (kw11) (rt4) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (callkw12) "pack" (m15)) →
    (ConcreteGlobalRead (rt13) f "LEFT" (g17)) →
    (kwNames (k_3) (rt13) = .ok kw19 (rt13)) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [g17, Val.int 5, Val.int 5])) (kw19) (rt13) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "Button" (g22)) →
    (ConcreteAttrRead (rt21) (arg0) "cancel" (a25)) →
    (kwNames (k_5) (rt21) = .ok kw26 (rt21)) →
    (ConcreteExtCall ext (g22) ((withSelf (.null) [call3, .str "Cancel", Val.int 10, a25])) (kw26) (rt21) (rt28) (callkw27)) →
    (rt28.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt28) (callkw27) "pack" (m30)) →
    (ConcreteGlobalRead (rt28) f "LEFT" (g32)) →
    (kwNames (k_3) (rt28) = .ok kw34 (rt28)) →
    (ConcreteExtCall ext (m30) ((withSelf (.null) [g32, Val.int 5, Val.int 5])) (kw34) (rt28) (rt36) (callkw35)) →
    (rt36.pendingExc = .null) →
    (ConcreteMethodRead (rt36) (arg0) "bind" (m38)) →
    (ConcreteAttrRead (rt36) (arg0) "ok" (a41)) →
    (ConcreteExtCall ext (m38) ((withSelf (.null) [.str "<Return>", a41])) ([]) (rt36) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteMethodRead (rt43) (arg0) "bind" (m45)) →
    (ConcreteAttrRead (rt43) (arg0) "cancel" (a48)) →
    (ConcreteExtCall ext (m45) ((withSelf (.null) [.str "<Escape>", a48])) ([]) (rt43) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteMethodRead (rt50) (call3) "pack" (m52)) →
    (ConcreteExtCall ext (m52) ((withSelf (.null) [])) ([]) (rt50) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 61) f none rt = .ok (.none) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt4 rt13 rt21 rt28 rt36 rt43 rt50 rt55 k_2 k_3 k_5 g1 arg0 call3 g5 a8 g9 callkw12 m15 g17 callkw20 g22 a25 callkw27 m30 g32 callkw35 m38 a41 call42 m45 a48 call49 m52 call54 kw11 kw19 kw26 kw34 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hga_8 hlg_9 hp_10 hcall_1 hp_14 hp_15 hgm_16 hlg_17 hp_18 hcall_2 hp_22 hlg_23 hga_24 hp_25 hcall_3 hp_29 hp_30 hgm_31 hlg_32 hp_33 hcall_4 hp_37 hgm_38 hga_39 hcall_5 hp_43 hgm_44 hga_45 hcall_6 hp_49 hgm_50 hcall_7 hp_54
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt14 := rt13
  let rt18 := rt14
  let rt23 := rt21
  let rt24 := rt23
  let rt29 := rt28
  let rt33 := rt29
  let rt37 := rt36
  let rt40 := rt37
  let rt44 := rt43
  let rt47 := rt44
  let rt51 := rt50
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt10 rt13 rt14 rt18 rt21 rt23 rt24 rt28 rt29 rt33 rt36 rt37 rt40 rt43 rt44 rt47 rt50 rt51 rt55 k_2 k_3 k_5 g1 arg0 call3 g5 a8 g9 callkw12 m15 .null g17 callkw20 g22 a25 callkw27 m30 .null g32 callkw35 m38 .null a41 call42 m45 .null a48 call49 m52 .null call54 kw11 kw19 kw26 kw34
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) hp_33 (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_37 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_43 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_45) (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_49 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_54

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (k_1 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py__QueryString_body_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_QueryDialog" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "body" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead (rt7) (arg0) "_QueryString__show" (a9)) →
    (a9 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt7 k_1 g1 m4 arg0 arg1 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_simpledialog_py__QueryString_body_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 k_1 g1 m4 .null arg0 arg1 call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (arg3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Notebook_tab_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_val_or_dict" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a6)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, arg3, a6, .str "tab", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hga_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Notebook_tab_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt18 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (call13 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Notebook_tabs_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "splitlist" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "tabs"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call13])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt14 rt18 k_2 arg0 a2 m4 a7 m9 a12 call13 call17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hgm_4 hga_5 hcall_0 hp_9 htr_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Notebook_tabs_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 k_2 arg0 a2 m4 .null a7 m9 .null a12 call13 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (arg3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_val_or_dict" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a6)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, arg3, a6, .str "pane", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hga_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (arg3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Style_configure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_val_or_dict" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a6)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, arg3, a6, .str "configure", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hga_7 hcall_0 hp_11 hp_12 htr_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Style_configure_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 rt10 arg2 g1 arg0 a4 arg3 a6 arg1 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (arg3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_column_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_val_or_dict" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a6)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, arg3, a6, .str "column", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hga_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_column_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt16 : Rt) (rt20 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (m9 : Val) (a12 : Val) (arg1 : Val) (call15 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_get_children_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "splitlist" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "call" (m9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a12)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12, .str "children", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [call15])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt16 rt20 k_2 arg0 a2 m4 a7 m9 a12 arg1 call15 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hgm_5 hga_6 htr_7 hcall_0 hp_11 htr_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  let rt14 := rt11
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_get_children_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 rt20 k_2 arg0 a2 m4 .null a7 m9 .null a12 arg1 call15 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (arg3 : Val) (m2 : Val) (call4 : Val) (arg2 : Val) (g8 : Val) (arg0 : Val) (a11 : Val) (a13 : Val) (arg1 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_heading_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) "get" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "command"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt5) (call4) false) →
    (arg2 = .none) →
    (ConcreteGlobalRead (rt5) f "_val_or_dict" (g8)) →
    (ConcreteAttrRead (rt5) (arg0) "tk" (a11)) →
    (ConcreteAttrRead (rt5) (arg0) "_w" (a13)) →
    (ConcreteExtCall ext (g8) ((withSelf (.null) [a11, arg3, a13, .str "heading", arg1])) ([]) (rt5) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt5 rt15 arg3 m2 call4 arg2 g8 arg0 a11 a13 arg1 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 htr_10 hp_11 hlg_12 hga_13 hga_14 hcall_1 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_heading_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt15 arg3 m2 .null call4 arg2 g8 arg0 a11 a13 arg1 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (arg3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_item_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_val_or_dict" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a6)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, arg3, a6, .str "item", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hga_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_item_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_set_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7, .str "set", arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt9 k_2 arg0 a2 m4 a7 arg1 arg2 arg3 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hga_6 hcall_0 hp_10 hp_11 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_set_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt9 k_2 arg0 a2 m4 .null a7 arg1 arg2 arg3 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (arg3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_val_or_dict" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a6)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, arg3, a6, .str "tag", .str "configure", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hga_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 arg2 g1 arg0 a4 arg3 a6 arg1 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g3)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [arg0, .str "typename"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "tuple" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (arg0) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt6 rt14 arg0 g3 call5 g9 g11 call13 h0 hc hip hst hown hrec hexc hp_0 htr_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17bl.w17bl_Lib_tkinter_ttk_py__tclobj_to_py_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 arg0 g3 call5 g9 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator__undo_sequence_code)) →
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
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hp_11
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator__undo_sequence_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt16 : Rt) (arg2 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (a12 : Val) (res13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator_distance_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Vec2D" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "abs" (g9)) →
    ((arg1 == .null) = false) →
    (ConcreteAttrRead (rt6) (arg0) "_position" (a12)) →
    (ConcreteBinOp (rt6) 10 ((arg1)) ((a12)) (res13)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [res13])) ([]) (rt6) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt6 rt16 arg2 g1 arg1 g3 call5 g9 arg0 a12 res13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hp_11 hlg_12 hp_13 hga_14 hbo_15 hcall_1 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TNavigator_distance_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 arg2 g1 arg1 g3 call5 g9 arg0 a12 res13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) hp_13 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_19

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (m4 : Val) (a7 : Val) (call8 : Val) (m11 : Val) (a14 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_color_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_color" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pencolor" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (arg0) "_color" (m11)) →
    (ConcreteAttrRead (rt9) (arg0) "_fillcolor" (a14)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [a14])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([call8, call15] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([call8, call15] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt9 rt16 k_1 arg1 arg0 m4 a7 call8 m11 a14 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hga_4 hcall_0 hp_8 hgm_9 hga_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_color_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt9 rt10 rt13 rt16 k_1 arg1 arg0 m4 .null a7 call8 m11 .null a14 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_fillcolor_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_color" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fillcolor" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt9 k_1 arg1 arg0 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hga_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_fillcolor_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt9 k_1 arg1 arg0 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_pencolor_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_color" (m4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pencolor" (a7)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt9 k_1 arg1 arg0 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hga_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_pencolor_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt9 k_1 arg1 arg0 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_pendown_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_drawing" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_pendown_wp.2.1) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_pensize_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pensize" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt k_1 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_pensize_wp.2.1) P (concreteOM P) f rt rt1 k_1 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_penup_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_drawing" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_penup_wp.2.2) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_resizemode_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_resizemode" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt k_1 k_2 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TPen_resizemode_wp.2.1) P (concreteOM P) f rt rt1 k_1 k_2 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cv" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "cget" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.str "bg"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt7 k_1 arg1 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 k_1 arg1 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cv" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "winfo_rgb" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.bool true) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a12 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase__resize_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cv" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ScrolledCanvas" (g5)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, g5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteAttrRead (rt8) (arg0) "canvwidth" (a12)) →
    (ConcreteAttrRead (rt8) (arg0) "canvheight" (a14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.ref (rt8).heap.size) { { rt8 with heap := (rt8).heap.push (.tuple ([a12, a14] : List Val).toArray) } with pyRecursionRemaining := ({ rt8 with heap := (rt8).heap.push (.tuple ([a12, a14] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt8 g1 arg0 a4 g5 call7 a12 a14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hga_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreenBase__resize_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt13 g1 arg0 a4 g5 call7 a12 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen__color_code k_1 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (ConcreteMethodRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (arg1) "startswith" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "#"])) ([]) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (arg1) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt5 k_1 k_3 k_4 arg0 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 htr_8
  let rt1 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen__color_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_1 k_3 k_4 arg0 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_3 : Val) (k_4 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_mode_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_mode" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt k_3 k_4 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_mode_wp.2.1) P (concreteOM P) f rt rt1 k_3 k_4 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_no_animation_code)) →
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
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hp_11
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_TurtleScreen_no_animation_wp.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 cf2 g3 dv5 arg0 arg1 call7 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Vec2D___rmul___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "float" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg1, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "NotImplemented" (g17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (g17) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 rt14 g1 arg1 g3 call5 g9 g11 call13 g17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14 hlg_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bm.w17bm_Lib_turtle_py_Vec2D___rmul___wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 g1 arg1 g3 call5 g9 g11 call13 g17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_6 : Val) (k_9 : Val) (k_10 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__undo_code k_6 k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undobuffer" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt k_6 k_9 k_10 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle__undo_wp.2) P (concreteOM P) f rt rt1 k_6 k_9 k_10 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_end_fill_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "filling" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt5 k_1 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_end_fill_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_1 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_3 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_shapetransform_code k_3)) →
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
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) (arg4) then 1 else 0) ^^^ 0) != 0)) = true) →
    (arg4 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_shapetrafo" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 26) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt k_3 arg1 arg2 arg3 arg4 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hga_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_shapetransform_wp.2.2.2.2.1) P (concreteOM P) f rt rt1 k_3 arg1 arg2 arg3 arg4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_9)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_shearfactor_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_shearfactor" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt k_2 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_shearfactor_wp.2.1) P (concreteOM P) f rt rt1 k_2 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_undo_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "undobuffer" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_RawTurtle_undo_wp.2) P (concreteOM P) f rt rt1 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt16 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (g10 : Val) (a13 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (callkw15 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_Turtle___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Turtle" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_screen" (a4)) →
    (a4 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "RawTurtle" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "__init__" (m8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Turtle" (g10)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g10) "_screen" (a13)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw14 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg0, a13, arg1, arg2, arg3])) (kw14) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt16 k_1 g1 a4 g5 m8 arg0 g10 a13 arg1 arg2 arg3 callkw15 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hp_6 hlg_7 hgm_8 hlg_9 hga_10 hp_11 hcall_0 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt7
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtle_py_Turtle___init___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt11 rt12 rt16 k_1 g1 a4 g5 m8 .null arg0 g10 a13 arg1 arg2 arg3 callkw15 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_15

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt20 : Rt) (rt28 : Rt) (rt36 : Rt) (k_0 : Val) (k_3 : Val) (k_4 : Val) (g1 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (callkw11 : Val) (a14 : Val) (m16 : Val) (arg2 : Val) (callkw19 : Val) (a22 : Val) (m24 : Val) (arg3 : Val) (callkw27 : Val) (a30 : Val) (m32 : Val) (arg4 : Val) (arg5 : Val) (callkw35 : Val) (kw10 : List String) (kw18 : List String) (kw26 : List String) (kw34 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo___main___py_DemoWindow_configGUI_code k_0 k_3 k_4)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "darwin" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "start_btn" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "config" (m8)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw10 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg1])) (kw10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead (rt12) (arg0) "stop_btn" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "config" (m16)) →
    (kwNames (k_0) (rt12) = .ok kw18 (rt12)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [arg2])) (kw18) (rt12) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrRead (rt20) (arg0) "clear_btn" (a22)) →
    (ConcreteMethodRead (rt20) (a22) "config" (m24)) →
    (kwNames (k_0) (rt20) = .ok kw26 (rt20)) →
    (ConcreteExtCall ext (m24) ((withSelf (.null) [arg3])) (kw26) (rt20) (rt28) (callkw27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrRead (rt28) (arg0) "output_lbl" (a30)) →
    (ConcreteMethodRead (rt28) (a30) "config" (m32)) →
    (kwNames (k_4) (rt28) = .ok kw34 (rt28)) →
    (ConcreteExtCall ext (m32) ((withSelf (.null) [arg4, arg5])) (kw34) (rt28) (rt36) (callkw35)) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 37) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt12 rt20 rt28 rt36 k_0 k_3 k_4 g1 arg0 a6 m8 arg1 callkw11 a14 m16 arg2 callkw19 a22 m24 arg3 callkw27 a30 m32 arg4 arg5 callkw35 kw10 kw18 kw26 kw34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 htr_7 hga_8 hgm_9 hp_10 hcall_0 hp_14 hga_15 hgm_16 hp_17 hcall_1 hp_21 hga_22 hgm_23 hp_24 hcall_2 hp_28 hga_29 hgm_30 hp_31 hcall_3 hp_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt12
  let rt15 := rt13
  let rt21 := rt20
  let rt23 := rt21
  let rt29 := rt28
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo___main___py_DemoWindow_configGUI_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt7 rt12 rt13 rt15 rt20 rt21 rt23 rt28 rt29 rt31 rt36 k_0 k_3 k_4 g1 arg0 a6 m8 .null arg1 callkw11 a14 m16 .null arg2 callkw19 a22 m24 .null arg3 callkw27 a30 m32 .null arg4 arg5 callkw35 kw10 kw18 kw26 kw34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) hp_17 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_23) hp_24 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_30) hp_31 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_35

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt16 : Rt) (rt23 : Rt) (rt31 : Rt) (rt40 : Rt) (rt45 : Rt) (rt53 : Rt) (rt62 : Rt) (rt67 : Rt) (rt75 : Rt) (k_1 : Val) (k_3 : Val) (g1 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (a15 : Val) (g17 : Val) (m20 : Val) (call22 : Val) (g24 : Val) (m27 : Val) (callkw30 : Val) (g32 : Val) (m35 : Val) (g37 : Val) (call39 : Val) (g41 : Val) (callkw44 : Val) (g46 : Val) (m49 : Val) (callkw52 : Val) (g54 : Val) (m57 : Val) (g59 : Val) (call61 : Val) (g63 : Val) (callkw66 : Val) (g68 : Val) (m71 : Val) (callkw74 : Val) (kw29 : List String) (kw43 : List String) (kw51 : List String) (kw65 : List String) (kw73 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_display_date_time_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "writer" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "clear" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "datetime" (g8)) →
    (ConcreteAttrRead (rt7) (g8) "now" (a11)) →
    (ConcreteExtCall ext (a11) ((withSelf (.null) [])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteAttrRead (rt13) (call12) "day" (a15)) →
    ((dictSetStr f.globals "current_day" (a15) : RM Unit) (rt13) = .ok () rt16) →
    (ConcreteGlobalRead (rt16) f "writer" (g17)) →
    (ConcreteMethodRead (rt16) (g17) "home" (m20)) →
    (ConcreteExtCall ext (m20) ((withSelf (.null) [])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteGlobalRead (rt23) f "writer" (g24)) →
    (ConcreteMethodRead (rt23) (g24) "forward" (m27)) →
    (kwNames (k_1) (rt23) = .ok kw29 (rt23)) →
    (ConcreteExtCall ext (m27) ((withSelf (.null) [Val.int 65])) (kw29) (rt23) (rt31) (callkw30)) →
    (rt31.pendingExc = .null) →
    (ConcreteGlobalRead (rt31) f "writer" (g32)) →
    (ConcreteMethodRead (rt31) (g32) "write" (m35)) →
    (ConcreteGlobalRead (rt31) f "wochentag" (g37)) →
    (ConcreteExtCall ext (g37) ((withSelf (.null) [call12])) ([]) (rt31) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteGlobalRead (rt40) f "dtfont" (g41)) →
    (kwNames (k_3) (rt40) = .ok kw43 (rt40)) →
    (ConcreteExtCall ext (m35) ((withSelf (.null) [call39, .str "center", g41])) (kw43) (rt40) (rt45) (callkw44)) →
    (rt45.pendingExc = .null) →
    (ConcreteGlobalRead (rt45) f "writer" (g46)) →
    (ConcreteMethodRead (rt45) (g46) "back" (m49)) →
    (kwNames (k_1) (rt45) = .ok kw51 (rt45)) →
    (ConcreteExtCall ext (m49) ((withSelf (.null) [Val.int 150])) (kw51) (rt45) (rt53) (callkw52)) →
    (rt53.pendingExc = .null) →
    (ConcreteGlobalRead (rt53) f "writer" (g54)) →
    (ConcreteMethodRead (rt53) (g54) "write" (m57)) →
    (ConcreteGlobalRead (rt53) f "datum" (g59)) →
    (ConcreteExtCall ext (g59) ((withSelf (.null) [call12])) ([]) (rt53) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (ConcreteGlobalRead (rt62) f "dtfont" (g63)) →
    (kwNames (k_3) (rt62) = .ok kw65 (rt62)) →
    (ConcreteExtCall ext (m57) ((withSelf (.null) [call61, .str "center", g63])) (kw65) (rt62) (rt67) (callkw66)) →
    (rt67.pendingExc = .null) →
    (ConcreteGlobalRead (rt67) f "writer" (g68)) →
    (ConcreteMethodRead (rt67) (g68) "forward" (m71)) →
    (kwNames (k_1) (rt67) = .ok kw73 (rt67)) →
    (ConcreteExtCall ext (m71) ((withSelf (.null) [Val.int 85])) (kw73) (rt67) (rt75) (callkw74)) →
    (rt75.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 58) f none rt = .ok (.none) { rt75 with pyRecursionRemaining := (rt75).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt7 rt13 rt16 rt23 rt31 rt40 rt45 rt53 rt62 rt67 rt75 k_1 k_3 g1 m4 call6 g8 a11 call12 a15 g17 m20 call22 g24 m27 callkw30 g32 m35 g37 call39 g41 callkw44 g46 m49 callkw52 g54 m57 g59 call61 g63 callkw66 g68 m71 callkw74 kw29 kw43 kw51 kw65 kw73 h0 hc hip hst hown hrec hexc hlg_0 hgm_1 hcall_0 hp_5 hlg_6 hga_7 hcall_1 hp_11 hp_12 hga_13 hp_14 hlg_15 hgm_16 hcall_2 hp_20 hlg_21 hgm_22 hp_23 hcall_3 hp_27 hlg_28 hgm_29 hlg_30 hcall_4 hp_34 hlg_35 hp_36 hcall_5 hp_40 hlg_41 hgm_42 hp_43 hcall_6 hp_47 hlg_48 hgm_49 hlg_50 hcall_7 hp_54 hlg_55 hp_56 hcall_8 hp_60 hlg_61 hgm_62 hp_63 hcall_9 hp_67
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt14 := rt13
  let rt18 := rt16
  let rt19 := rt18
  let rt25 := rt23
  let rt26 := rt25
  let rt33 := rt31
  let rt34 := rt33
  let rt38 := rt34
  let rt42 := rt40
  let rt47 := rt45
  let rt48 := rt47
  let rt55 := rt53
  let rt56 := rt55
  let rt60 := rt56
  let rt64 := rt62
  let rt69 := rt67
  let rt70 := rt69
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_display_date_time_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt9 rt10 rt13 rt14 rt16 rt18 rt19 rt23 rt25 rt26 rt31 rt33 rt34 rt38 rt40 rt42 rt45 rt47 rt48 rt53 rt55 rt56 rt60 rt62 rt64 rt67 rt69 rt70 rt75 k_1 k_3 g1 m4 .null call6 g8 a11 call12 a15 g17 m20 .null call22 g24 m27 .null callkw30 g32 m35 .null g37 call39 g41 callkw44 g46 m49 .null callkw52 g54 m57 .null g59 call61 g63 callkw66 g68 m71 .null callkw74 kw29 kw43 kw51 kw65 kw73
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_22) hp_23 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) hp_36 (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_40 (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_42) hp_43 (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_47 (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_49) (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_54 (concrete_loadGlobal_of_read _ _ _ _ hlg_55) hp_56 (concreteExtCall_methodParts hcall_8 _) (concreteExtCall_isFunction hcall_8 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_8) hp_60 (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_62) hp_63 (concreteExtCall_methodParts hcall_9 _) (concreteExtCall_isFunction hcall_9 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_9) hp_67

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt16 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt32 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (neg7 : Val) (res9 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g17 : Val) (arg2 : Val) (call19 : Val) (g21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (arg0 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_make_hand_shape_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "reset" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "jump" (g5)) →
    (ConcreteNeg ((arg1)) (neg7)) →
    (ConcreteBinOp (rt4) 5 ((neg7)) ((.float (UInt64.ofNat 4594572339843380019))) (res9)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [res9])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "begin_poly" (g13)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "hand" (g17)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [arg1, arg2])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "end_poly" (g21)) →
    (ConcreteExtCall ext (g21) ((withSelf (.null) [])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "get_poly" (g25)) →
    (ConcreteExtCall ext (g25) ((withSelf (.null) [])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt28) f "register_shape" (g29)) →
    (ConcreteExtCall ext (g29) ((withSelf (.null) [arg0, call27])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 31) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt4 rt12 rt16 rt20 rt24 rt28 rt32 g1 call3 g5 arg1 neg7 res9 call11 g13 call15 g17 arg2 call19 g21 call23 g25 call27 g29 arg0 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hlg_8 hng_9 hbo_10 hcall_1 hp_14 hlg_15 hcall_2 hp_19 hlg_20 hcall_3 hp_24 hlg_25 hcall_4 hp_29 hlg_30 hcall_5 hp_34 hp_35 hlg_36 hcall_6 hp_40
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt22 := rt20
  let rt26 := rt24
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_clock_py_make_hand_shape_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 g1 call3 g5 arg1 neg7 res9 call11 g13 call15 g17 arg2 call19 g21 call23 g25 call27 g29 arg0 call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_negative_of_neg P ext ctx _ _ _ hng_9) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_34 hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_40

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt32 : Rt) (rt36 : Rt) (rt40 : Rt) (g1 : Val) (arg0 : Val) (res3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g17 : Val) (call19 : Val) (g21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (call31 : Val) (g33 : Val) (call35 : Val) (g37 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_penrose_py_dart_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "f" (g1)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 ((g1)) ((arg0)) (res3)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "lt" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [Val.int 36])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "fd" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "rt" (g13)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [Val.int 144])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "fd" (g17)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [res3])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "lt" (g21)) →
    (ConcreteExtCall ext (g21) ((withSelf (.null) [Val.int 36])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "fd" (g25)) →
    (ConcreteExtCall ext (g25) ((withSelf (.null) [res3])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "rt" (g29)) →
    (ConcreteExtCall ext (g29) ((withSelf (.null) [Val.int 144])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteGlobalRead (rt32) f "fd" (g33)) →
    (ConcreteExtCall ext (g33) ((withSelf (.null) [arg0])) ([]) (rt32) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteGlobalRead (rt36) f "rt" (g37)) →
    (ConcreteExtCall ext (g37) ((withSelf (.null) [Val.int 144])) ([]) (rt36) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 44) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt8 rt12 rt16 rt20 rt24 rt28 rt32 rt36 rt40 g1 arg0 res3 g5 call7 g9 call11 g13 call15 g17 call19 g21 call23 g25 call27 g29 call31 g33 call35 g37 call39 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hp_3 hlg_4 hcall_0 hp_8 hlg_9 hcall_1 hp_13 hlg_14 hcall_2 hp_18 hlg_19 hcall_3 hp_23 hlg_24 hcall_4 hp_28 hlg_29 hcall_5 hp_33 hlg_34 hcall_6 hp_38 hlg_39 hcall_7 hp_43 hlg_44 hcall_8 hp_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt22 := rt20
  let rt26 := rt24
  let rt30 := rt28
  let rt34 := rt32
  let rt38 := rt36
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_penrose_py_dart_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 g1 arg0 res3 g5 call7 g9 call11 g13 call15 g17 call19 g21 call23 g25 call27 g29 call31 g33 call35 g37 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (concreteExtCall_methodParts hcall_8 _) (concreteExtCall_isFunction hcall_8 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_8) hp_48

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt32 : Rt) (rt36 : Rt) (rt40 : Rt) (g1 : Val) (arg0 : Val) (res3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g17 : Val) (call19 : Val) (g21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (call31 : Val) (g33 : Val) (call35 : Val) (g37 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_penrose_py_kite_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "f" (g1)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 ((g1)) ((arg0)) (res3)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "lt" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [Val.int 36])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "fd" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "rt" (g13)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [Val.int 108])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "fd" (g17)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [res3])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "rt" (g21)) →
    (ConcreteExtCall ext (g21) ((withSelf (.null) [Val.int 36])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "fd" (g25)) →
    (ConcreteExtCall ext (g25) ((withSelf (.null) [res3])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "rt" (g29)) →
    (ConcreteExtCall ext (g29) ((withSelf (.null) [Val.int 108])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteGlobalRead (rt32) f "fd" (g33)) →
    (ConcreteExtCall ext (g33) ((withSelf (.null) [arg0])) ([]) (rt32) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteGlobalRead (rt36) f "rt" (g37)) →
    (ConcreteExtCall ext (g37) ((withSelf (.null) [Val.int 144])) ([]) (rt36) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 44) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt8 rt12 rt16 rt20 rt24 rt28 rt32 rt36 rt40 g1 arg0 res3 g5 call7 g9 call11 g13 call15 g17 call19 g21 call23 g25 call27 g29 call31 g33 call35 g37 call39 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hp_3 hlg_4 hcall_0 hp_8 hlg_9 hcall_1 hp_13 hlg_14 hcall_2 hp_18 hlg_19 hcall_3 hp_23 hlg_24 hcall_4 hp_28 hlg_29 hcall_5 hp_33 hlg_34 hcall_6 hp_38 hlg_39 hcall_7 hp_43 hlg_44 hcall_8 hp_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt22 := rt20
  let rt26 := rt24
  let rt30 := rt28
  let rt34 := rt32
  let rt38 := rt36
  have hw := (PyLean.Bytecode.Wave17bn.w17bn_Lib_turtledemo_penrose_py_kite_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 g1 arg0 res3 g5 call7 g9 call11 g13 call15 g17 call19 g21 call23 g25 call27 g29 call31 g33 call35 g37 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (concreteExtCall_methodParts hcall_8 _) (concreteExtCall_isFunction hcall_8 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_8) hp_48

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (rt22 : Rt) (rt24 : Rt) (rt28 : Rt) (rt32 : Rt) (rt36 : Rt) (rt42 : Rt) (rt44 : Rt) (rt48 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g17 : Val) (g19 : Val) (call21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (call31 : Val) (g33 : Val) (call35 : Val) (g37 : Val) (g39 : Val) (call41 : Val) (call43 : Val) (g45 : Val) (call47 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_penrose_py_makeshapes_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tracer" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "begin_poly" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "kite" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [Val.int 100])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "end_poly" (g13)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "register_shape" (g17)) →
    (ConcreteGlobalRead (rt16) f "get_poly" (g19)) →
    (ConcreteExtCall ext (g19) ((withSelf (.null) [])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [.str "kite", call21])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "begin_poly" (g25)) →
    (ConcreteExtCall ext (g25) ((withSelf (.null) [])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "dart" (g29)) →
    (ConcreteExtCall ext (g29) ((withSelf (.null) [Val.int 100])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteGlobalRead (rt32) f "end_poly" (g33)) →
    (ConcreteExtCall ext (g33) ((withSelf (.null) [])) ([]) (rt32) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteGlobalRead (rt36) f "register_shape" (g37)) →
    (ConcreteGlobalRead (rt36) f "get_poly" (g39)) →
    (ConcreteExtCall ext (g39) ((withSelf (.null) [])) ([]) (rt36) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteExtCall ext (g37) ((withSelf (.null) [.str "dart", call41])) ([]) (rt42) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteGlobalRead (rt44) f "tracer" (g45)) →
    (ConcreteExtCall ext (g45) ((withSelf (.null) [Val.int 1])) ([]) (rt44) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 44) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt4 rt8 rt12 rt16 rt22 rt24 rt28 rt32 rt36 rt42 rt44 rt48 g1 call3 g5 call7 g9 call11 g13 call15 g17 g19 call21 call23 g25 call27 g29 call31 g33 call35 g37 g39 call41 call43 g45 call47 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4 hlg_5 hcall_1 hp_9 hlg_10 hcall_2 hp_14 hlg_15 hcall_3 hp_19 hlg_20 hlg_21 hcall_4 hp_25 hcall_5 hp_29 hlg_30 hcall_6 hp_34 hlg_35 hcall_7 hp_39 hlg_40 hcall_8 hp_44 hlg_45 hlg_46 hcall_9 hp_50 hcall_10 hp_54 hlg_55 hcall_11 hp_59
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt26 := rt24
  let rt30 := rt28
  let rt34 := rt32
  let rt38 := rt36
  let rt40 := rt38
  let rt46 := rt44
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_penrose_py_makeshapes_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 g1 call3 g5 call7 g9 call11 g13 call15 g17 g19 call21 call23 g25 call27 g29 call31 g33 call35 g37 g39 call41 call43 g45 call47
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_25 (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concreteExtCall_methodParts hcall_8 _) (concreteExtCall_isFunction hcall_8 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_8) hp_44 (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (concreteExtCall_methodParts hcall_9 _) (concreteExtCall_isFunction hcall_9 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_9) hp_50 (concreteExtCall_methodParts hcall_10 _) (concreteExtCall_isFunction hcall_10 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_10) hp_54 (concrete_loadGlobal_of_read _ _ _ _ hlg_55) (concreteExtCall_methodParts hcall_11 _) (concreteExtCall_isFunction hcall_11 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_11) hp_59

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt18 : Rt) (rt24 : Rt) (rt30 : Rt) (g1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (g19 : Val) (g21 : Val) (call23 : Val) (g25 : Val) (g27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_enable_keys_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "onkey" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "start_isort" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [g3, .str "i"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "onkey" (g7)) →
    (ConcreteGlobalRead (rt6) f "start_ssort" (g9)) →
    (ConcreteExtCall ext (g7) ((withSelf (.null) [g9, .str "s"])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "onkey" (g13)) →
    (ConcreteGlobalRead (rt12) f "start_qsort" (g15)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [g15, .str "q"])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "onkey" (g19)) →
    (ConcreteGlobalRead (rt18) f "randomize" (g21)) →
    (ConcreteExtCall ext (g19) ((withSelf (.null) [g21, .str "r"])) ([]) (rt18) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "onkey" (g25)) →
    (ConcreteGlobalRead (rt24) f "bye" (g27)) →
    (ConcreteExtCall ext (g25) ((withSelf (.null) [g27, .str "space"])) ([]) (rt24) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 29) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt6 rt12 rt18 rt24 rt30 g1 g3 call5 g7 g9 call11 g13 g15 call17 g19 g21 call23 g25 g27 call29 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hcall_0 hp_5 hlg_6 hlg_7 hcall_1 hp_11 hlg_12 hlg_13 hcall_2 hp_17 hlg_18 hlg_19 hcall_3 hp_23 hlg_24 hlg_25 hcall_4 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt22 := rt20
  let rt26 := rt24
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_enable_keys_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 g1 g3 call5 g7 g9 call11 g13 g15 call17 g19 g21 call23 g25 g27 call29
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_29

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt18 : Rt) (rt22 : Rt) (rt28 : Rt) (rt35 : Rt) (rt39 : Rt) (k_1 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (g19 : Val) (call21 : Val) (g23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (g31 : Val) (callkw34 : Val) (g36 : Val) (call38 : Val) (kw33 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_start_isort_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "disable_keys" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "clear" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "show_text" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [.str "Insertion Sort"])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "isort" (g13)) →
    (ConcreteGlobalRead (rt12) f "s" (g15)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [g15])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "clear" (g19)) →
    (ConcreteExtCall ext (g19) ((withSelf (.null) [])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "show_text" (g23)) →
    (ConcreteGlobalRead (rt22) f "instructions1" (g25)) →
    (ConcreteExtCall ext (g23) ((withSelf (.null) [g25])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "show_text" (g29)) →
    (ConcreteGlobalRead (rt28) f "instructions2" (g31)) →
    (kwNames (k_1) (rt28) = .ok kw33 (rt28)) →
    (ConcreteExtCall ext (g29) ((withSelf (.null) [g31, Val.int 1])) (kw33) (rt28) (rt35) (callkw34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "enable_keys" (g36)) →
    (ConcreteExtCall ext (g36) ((withSelf (.null) [])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 34) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt4 rt8 rt12 rt18 rt22 rt28 rt35 rt39 k_1 g1 call3 g5 call7 g9 call11 g13 g15 call17 g19 call21 g23 g25 call27 g29 g31 callkw34 g36 call38 kw33 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4 hlg_5 hcall_1 hp_9 hlg_10 hcall_2 hp_14 hlg_15 hlg_16 hcall_3 hp_20 hlg_21 hcall_4 hp_25 hlg_26 hlg_27 hcall_5 hp_31 hlg_32 hlg_33 hp_34 hcall_6 hp_38 hlg_39 hcall_7 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt24 := rt22
  let rt26 := rt24
  let rt30 := rt28
  let rt32 := rt30
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_start_isort_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt35 rt37 rt39 k_1 g1 call3 g5 call7 g9 call11 g13 g15 call17 g19 call21 g23 g25 call27 g29 g31 callkw34 g36 call38 kw33
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) hp_34 (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_43

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt22 : Rt) (rt26 : Rt) (rt30 : Rt) (rt36 : Rt) (rt43 : Rt) (rt47 : Rt) (k_1 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (g19 : Val) (call21 : Val) (res23 : Val) (call25 : Val) (g27 : Val) (call29 : Val) (g31 : Val) (g33 : Val) (call35 : Val) (g37 : Val) (g39 : Val) (callkw42 : Val) (g44 : Val) (call46 : Val) (kw41 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_start_qsort_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "disable_keys" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "clear" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "show_text" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [.str "Quicksort"])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "qsort" (g13)) →
    (ConcreteGlobalRead (rt12) f "s" (g15)) →
    (ConcreteGlobalRead (rt12) f "len" (g17)) →
    (ConcreteGlobalRead (rt12) f "s" (g19)) →
    (ConcreteExtCall ext (g17) ((withSelf (.null) [g19])) ([]) (rt12) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp (rt22) 10 ((call21)) ((Val.int 1)) (res23)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [g15, Val.int 0, res23])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteGlobalRead (rt26) f "clear" (g27)) →
    (ConcreteExtCall ext (g27) ((withSelf (.null) [])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteGlobalRead (rt30) f "show_text" (g31)) →
    (ConcreteGlobalRead (rt30) f "instructions1" (g33)) →
    (ConcreteExtCall ext (g31) ((withSelf (.null) [g33])) ([]) (rt30) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteGlobalRead (rt36) f "show_text" (g37)) →
    (ConcreteGlobalRead (rt36) f "instructions2" (g39)) →
    (kwNames (k_1) (rt36) = .ok kw41 (rt36)) →
    (ConcreteExtCall ext (g37) ((withSelf (.null) [g39, Val.int 1])) (kw41) (rt36) (rt43) (callkw42)) →
    (rt43.pendingExc = .null) →
    (ConcreteGlobalRead (rt43) f "enable_keys" (g44)) →
    (ConcreteExtCall ext (g44) ((withSelf (.null) [])) ([]) (rt43) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 40) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt4 rt8 rt12 rt22 rt26 rt30 rt36 rt43 rt47 k_1 g1 call3 g5 call7 g9 call11 g13 g15 g17 g19 call21 res23 call25 g27 call29 g31 g33 call35 g37 g39 callkw42 g44 call46 kw41 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4 hlg_5 hcall_1 hp_9 hlg_10 hcall_2 hp_14 hlg_15 hlg_16 hlg_17 hlg_18 hcall_3 hp_22 hbo_23 hcall_4 hp_27 hlg_28 hcall_5 hp_32 hlg_33 hlg_34 hcall_6 hp_38 hlg_39 hlg_40 hp_41 hcall_7 hp_45 hlg_46 hcall_8 hp_50
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt28 := rt26
  let rt32 := rt30
  let rt34 := rt32
  let rt38 := rt36
  let rt40 := rt38
  let rt45 := rt43
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_start_qsort_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt43 rt45 rt47 k_1 g1 call3 g5 call7 g9 call11 g13 g15 g17 g19 call21 res23 call25 g27 call29 g31 g33 call35 g37 g39 callkw42 g44 call46 kw41
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_22 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) hp_41 (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_45 (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (concreteExtCall_methodParts hcall_8 _) (concreteExtCall_isFunction hcall_8 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_8) hp_50

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt18 : Rt) (rt22 : Rt) (rt28 : Rt) (rt35 : Rt) (rt39 : Rt) (k_1 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (g19 : Val) (call21 : Val) (g23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (g31 : Val) (callkw34 : Val) (g36 : Val) (call38 : Val) (kw33 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_start_ssort_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "disable_keys" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "clear" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "show_text" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [.str "Selection Sort"])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "ssort" (g13)) →
    (ConcreteGlobalRead (rt12) f "s" (g15)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [g15])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "clear" (g19)) →
    (ConcreteExtCall ext (g19) ((withSelf (.null) [])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "show_text" (g23)) →
    (ConcreteGlobalRead (rt22) f "instructions1" (g25)) →
    (ConcreteExtCall ext (g23) ((withSelf (.null) [g25])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "show_text" (g29)) →
    (ConcreteGlobalRead (rt28) f "instructions2" (g31)) →
    (kwNames (k_1) (rt28) = .ok kw33 (rt28)) →
    (ConcreteExtCall ext (g29) ((withSelf (.null) [g31, Val.int 1])) (kw33) (rt28) (rt35) (callkw34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "enable_keys" (g36)) →
    (ConcreteExtCall ext (g36) ((withSelf (.null) [])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 34) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt4 rt8 rt12 rt18 rt22 rt28 rt35 rt39 k_1 g1 call3 g5 call7 g9 call11 g13 g15 call17 g19 call21 g23 g25 call27 g29 g31 callkw34 g36 call38 kw33 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4 hlg_5 hcall_1 hp_9 hlg_10 hcall_2 hp_14 hlg_15 hlg_16 hcall_3 hp_20 hlg_21 hcall_4 hp_25 hlg_26 hlg_27 hcall_5 hp_31 hlg_32 hlg_33 hp_34 hcall_6 hp_38 hlg_39 hcall_7 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt24 := rt22
  let rt26 := rt24
  let rt30 := rt28
  let rt32 := rt30
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave17bo.w17bo_Lib_turtledemo_sorting_animate_py_start_ssort_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt35 rt37 rt39 k_1 g1 call3 g5 call7 g9 call11 g13 g15 call17 g19 call21 g23 g25 call27 g29 g31 callkw34 g36 call38 kw33
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) hp_34 (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_43

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (k_3 : Val) (g1 : Val) (call3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_email__header_value_parser_py_get_invalid_parameter_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "InvalidParameter" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (arg0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.ref (rt4).heap.size) { { rt4 with heap := (rt4).heap.push (.tuple ([call3, arg0] : List Val).toArray) } with pyRecursionRemaining := ({ rt4 with heap := (rt4).heap.push (.tuple ([call3, arg0] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt4 k_3 g1 call3 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_email__header_value_parser_py_get_invalid_parameter_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 k_3 g1 call3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (res1 : Val) (g3 : Val) (a6 : Val) (res7 : Val) (res9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_mktime_tz_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg0)) ((Val.int 9)) (res1)) →
    (res1 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "mktime" (a6)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg0)) ((k_1)) (res7)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((res7)) ((k_2)) (res9)) →
    (ConcreteExtCall ext (a6) ((withSelf (.null) [res9])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt12 k_1 k_2 arg0 res1 g3 a6 res7 res9 call11 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hp_2 hlg_3 hga_4 hbo_5 hbo_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_mktime_tz_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 k_1 k_2 arg0 res1 g3 a6 res7 res9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_parsedate_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "parsedate_tz" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "isinstance" (g5)) →
    (ConcreteGlobalRead (rt4) f "tuple" (g7)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [call3, g7])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call3) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt4 rt10 k_1 g1 arg0 call3 g5 g7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hlg_8 hcall_1 hp_12 htr_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_email__parseaddr_py_parsedate_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 k_1 g1 arg0 call3 g5 g7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_expanduser_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "drive" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P f rt k_1 k_4 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_expanduser_wp.2.1) P (concreteOM P) f rt rt1 rt4 k_1 k_4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_block_device_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "S_ISBLK" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stat" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (call6) "st_mode" (a9)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a9])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt7 rt11 g1 arg0 m4 call6 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hga_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_block_device_wp.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 g1 arg0 m4 .null call6 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_char_device_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "S_ISCHR" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stat" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (call6) "st_mode" (a9)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a9])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt7 rt11 g1 arg0 m4 call6 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hga_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_char_device_wp.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 g1 arg0 m4 .null call6 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (k_1 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (m8 : Val) (arg0 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_dir_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "path" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "isdir" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt11 k_1 arg1 g3 a6 m8 arg0 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_dir_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt7 rt11 k_1 arg1 g3 a6 m8 .null arg0 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_fifo_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "S_ISFIFO" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stat" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (call6) "st_mode" (a9)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a9])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt7 rt11 g1 arg0 m4 call6 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hga_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_fifo_wp.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 g1 arg0 m4 .null call6 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (k_1 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (m8 : Val) (arg0 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_file_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "path" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "isfile" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt11 k_1 arg1 g3 a6 m8 arg0 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_file_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt7 rt11 k_1 arg1 g3 a6 m8 .null arg0 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_socket_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "S_ISSOCK" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stat" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (call6) "st_mode" (a9)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a9])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt7 rt11 g1 arg0 m4 call6 a9 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hga_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_Path_is_socket_wp.1) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 g1 arg0 m4 .null call6 a9 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath___ge___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PurePath" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "NotImplemented" (g9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (g9) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 g9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath___ge___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg1 g3 call5 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath___le___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PurePath" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "NotImplemented" (g9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (g9) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 g9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath___le___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg1 g3 call5 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_str" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 6) f none rt = .ok (a2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath___str___wp.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_is_absolute_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "parser" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "posixpath" (g3)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (g3) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "parser" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "isabs" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt11 arg0 a2 g3 a6 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hp_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py_PurePath_is_absolute_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt11 arg0 a2 g3 a6 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_exists_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_entry" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 13) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P f rt k_1 arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_exists_wp.2.1) P (concreteOM P) f rt rt1 rt4 rt6 k_1 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (a8 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_is_dir_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_entry" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stat_result" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_STAT_RESULT_ERROR" (g9)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) (g9) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 18) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt k_1 arg0 a2 arg1 a8 g9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 htr_4 hga_5 hlg_6 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_is_dir_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 rt6 rt7 rt10 k_1 arg0 a2 arg1 a8 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (a8 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_is_file_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_entry" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stat_result" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_STAT_RESULT_ERROR" (g9)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) (g9) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 18) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P f rt k_1 arg0 a2 arg1 a8 g9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 htr_4 hga_5 hlg_6 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_is_file_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 rt6 rt7 rt10 k_1 arg0 a2 arg1 a8 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (g7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_is_symlink_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_entry" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lstat_result" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_STAT_RESULT_ERROR" (g7)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) (g7) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 14) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P f rt k_1 arg0 a2 a6 g7 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hlg_4 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave17c.w17c_Lib_pathlib___init___py__Info_is_symlink_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 rt5 rt8 k_1 arg0 a2 a6 g7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec)))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, b_67_thm⟩⟩⟩⟩⟩⟩⟩

def shard38_bridge_count : Nat := 68
def shard38_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard38_bridge_thm : shard38_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-38"
    pyFile := "Lib/tkinter/colorchooser.py"
    pyFns := ["libBridgesExt_shard_38"]
    statement := "Concrete ObjModel bridges for 68 real Lib functions (18 pure concreteOM, 50 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt38.lean"
    status := .proven
    prop := ``shard38_bridge_spec
    thm := some ``shard38_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt38
