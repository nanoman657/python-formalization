import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave17bg
import PyLean.Bytecode.Wave17bh
import PyLean.Bytecode.Wave17bi
import PyLean.Bytecode.Wave17bj
import PyLean.Bytecode.Wave17bk

/-!
PyLean.Tier2.LibBridgesExt37 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 37, 68 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt37

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_editor_py_IndentSearcher_readline_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "finished" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_editor_py_IndentSearcher_readline_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_format_py_Indents_change_indentwidth_event_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "editwin" (a2)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "askinteger" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "text" (a6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "indentwidth" (a8)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [.str "Indent width", .str "New indent width (2-16)\n(Always use 8 when using tabs)", a6, a8, Val.int 2, Val.int 16])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt11) (callkw10) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (.str "break") { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt11 k_2 arg0 a2 g3 a6 a8 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hga_4 hga_5 hp_6 hcall_0 hp_10 hp_11 htr_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_format_py_Indents_change_indentwidth_event_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt11 rt13 k_2 arg0 a2 g3 a6 a8 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt25 : Rt) (k_5 : Val) (k_7 : Val) (k_8 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (res9 : Val) (res11 : Val) (res13 : Val) (res15 : Val) (res17 : Val) (res19 : Val) (a22 : Val) (callkw24 : Val) (kw23 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_format_py_Indents_toggle_tabs_event_code k_5 k_7 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "editwin" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "usetabs" (a4)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "askyesno" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((k_7)) ((a4)) (res7)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((.str "Turn tabs ")) ((res7)) (res9)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((res9)) ((.str "?\nIndent width ")) (res11)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((k_8)) ((a4)) (res13)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((res11)) ((res13)) (res15)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((res15)) ((.str " 8.")) (res17)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((res17)) ((.str "\n Note: a tab is always 8 columns")) (res19)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "text" (a22)) →
    (kwNames (k_5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw23 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [.str "Toggle tabs", res19, a22])) (kw23) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt25) (callkw24)) →
    (rt25.pendingExc = .null) →
    (ConcreteTruthy (rt25) (callkw24) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 33) f none rt = .ok (.str "break") { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt25 k_5 k_7 k_8 arg0 a2 a4 g5 res7 res9 res11 res13 res15 res17 res19 a22 callkw24 kw23 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hlg_5 hbo_6 hbo_7 hbo_8 hbo_9 hbo_10 hbo_11 hbo_12 hga_13 hp_14 hcall_0 hp_18 htr_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt21 := rt20
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_format_py_Indents_toggle_tabs_event_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt25 rt27 k_5 k_7 k_8 arg0 a2 a4 g5 res7 res9 res11 res13 res15 res17 res19 a22 callkw24 kw23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_18 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_19)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt15 : Rt) (rt24 : Rt) (rt29 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (g12 : Val) (call14 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (m26 : Val) (arg1 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_grep_py_grep_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_root" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "searchengine" (g6)) →
    (ConcreteAttrRead (rt5) (g6) "get" (a9)) →
    (ConcreteExtCall ext (a9) ((withSelf (.null) [call4])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "hasattr" (g12)) →
    (ConcreteExtCall ext (g12) ((withSelf (.null) [call10, .str "_grepdialog"])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) true) →
    (ConcreteAttrRead (rt15) (call10) "_grepdialog" (a19)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt15) (arg0) "get" (m21)) →
    (ConcreteExtCall ext (m21) ((withSelf (.null) [.str "sel.first", .str "sel.last"])) ([]) (rt15) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt24) (a19) "open" (m26)) →
    (ConcreteExtCall ext (m26) ((withSelf (.null) [arg0, call23, arg1])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 35) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt5 rt11 rt15 rt24 rt29 arg0 m2 call4 g6 a9 call10 g12 call14 a19 m21 call23 m26 arg1 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13 hp_14 hlg_15 hcall_2 hp_19 htr_20 hga_21 hp_22 hgm_23 hcall_3 hp_27 hp_28 hgm_29 hcall_4 hp_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt13 := rt11
  let rt17 := rt15
  let rt18 := rt17
  let rt20 := rt18
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_grep_py_grep_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 rt13 rt15 rt17 rt18 rt20 rt24 rt25 rt29 arg0 m2 .null call4 g6 a9 call10 g12 call14 a19 m21 .null call23 m26 .null arg1 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_27 hp_28 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_33

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_hyperparser_py_HyperParser_is_in_string_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isopener" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "indexbracket" (a4)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((a2)) ((a4)) (res5)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (res5) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt k_1 arg0 a2 a4 res5 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hbo_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_hyperparser_py_HyperParser_is_in_string_wp.2.2) P (concreteOM P) f rt rt1 rt3 rt6 rt8 k_1 arg0 a2 a4 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_idle_test_mock_tk_py_Text_insert_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P f rt k_2 arg2 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_idle_test_mock_tk_py_Text_insert_wp.2) P (concreteOM P) f rt rt2 k_2 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_0 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_iomenu_py_IOBinding_defaultfilename_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "filename" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "dirname" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "dirname" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 16) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str ""] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str ""] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt k_0 arg0 a2 a6 a10 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 htr_4 hga_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_iomenu_py_IOBinding_defaultfilename_wp.2.1) P (concreteOM P) f rt rt1 rt4 rt5 rt8 rt9 k_0 arg0 a2 a6 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_5)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_6 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_iomenu_py_IOBinding_encode_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (arg1) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt6 k_6 g1 arg1 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_iomenu_py_IOBinding_encode_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 k_6 g1 arg1 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_iomenu_py_IOBinding_save_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "filename" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "save_as" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead (rt9) (arg0) "text" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "focus_set" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.str "break") { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt9 rt16 k_2 arg0 a2 m6 arg1 call8 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hgm_4 hcall_0 hp_8 hga_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_iomenu_py_IOBinding_save_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt9 rt10 rt12 rt16 k_2 arg0 a2 m6 .null arg1 call8 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_macosx_py_hideTkConsole_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "call" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.str "console", .str "hide"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_macosx_py_hideTkConsole_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_4 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_multicall_py__parse_sequence_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt k_4 arg0 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_multicall_py__parse_sequence_wp.2) P (concreteOM P) f rt rt2 k_4 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_parenmatch_py_ParenMatch_activate_restore_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_restore_active" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_parenmatch_py_ParenMatch_activate_restore_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_parenmatch_py_ParenMatch_deactivate_restore_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "is_restore_active" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bg.w17bg_Lib_idlelib_parenmatch_py_ParenMatch_deactivate_restore_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt25 : Rt) (rt32 : Rt) (rt37 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg2 : Val) (g11 : Val) (call13 : Val) (a18 : Val) (arg0 : Val) (a20 : Val) (m22 : Val) (call24 : Val) (m27 : Val) (a30 : Val) (call31 : Val) (m34 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_percolator_py_Percolator_insertfilterafter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Delegator" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "Delegator" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg2, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteAttrRead (rt14) (arg1) "delegate" (a18)) →
    (a18 = .none) →
    (ConcreteAttrRead (rt14) (arg0) "top" (a20)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt14) (a20) "resetcache" (m22)) →
    (ConcreteExtCall ext (m22) ((withSelf (.null) [])) ([]) (rt14) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (((((if pyIs (rt25) (a20) (arg2) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteMethodRead (rt25) (arg1) "setdelegate" (m27)) →
    (ConcreteAttrRead (rt25) (a20) "delegate" (a30)) →
    (ConcreteExtCall ext (m27) ((withSelf (.null) [a30])) ([]) (rt25) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteMethodRead (rt32) (a20) "setdelegate" (m34)) →
    (ConcreteExtCall ext (m34) ((withSelf (.null) [arg1])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 40) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt6 rt14 rt25 rt32 rt37 g1 arg1 g3 call5 g9 arg2 g11 call13 a18 arg0 a20 m22 call24 m27 a30 call31 m34 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hlg_11 hcall_1 hp_15 htr_16 hga_17 hp_18 hga_19 hp_20 hgm_21 hcall_2 hp_25 hp_26 hgm_27 hga_28 hcall_3 hp_32 hgm_33 hcall_4 hp_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  let rt26 := rt25
  let rt29 := rt26
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_percolator_py_Percolator_insertfilterafter_wp.2.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt21 rt25 rt26 rt29 rt32 rt33 rt37 g1 arg1 g3 call5 g9 arg2 g11 call13 a18 arg0 a20 m22 .null call24 m27 .null a30 call31 m34 .null call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_19) hp_20 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_37

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt21 : Rt) (rt26 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (a10 : Val) (arg0 : Val) (a12 : Val) (a14 : Val) (m16 : Val) (a19 : Val) (call20 : Val) (m23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_percolator_py_Percolator_removefilter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Delegator" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead (rt6) (arg1) "delegate" (a10)) →
    (a10 ≠ .none) →
    (ConcreteAttrRead (rt6) (arg0) "top" (a12)) →
    (2 < f.fast.size) →
    (((((if pyIs (rt6) (a12) (arg1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrRead (rt6) (a12) "delegate" (a14)) →
    (((((if pyIs (rt6) (a14) (arg1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteMethodRead (rt6) (a12) "setdelegate" (m16)) →
    (ConcreteAttrRead (rt6) (arg1) "delegate" (a19)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [a19])) ([]) (rt6) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteMethodRead (rt21) (arg1) "setdelegate" (m23)) →
    (ConcreteExtCall ext (m23) ((withSelf (.null) [.none])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 35) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 rt21 rt26 g1 arg1 g3 call5 a10 arg0 a12 a14 m16 a19 call20 m23 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hp_10 hga_11 hp_12 hp_13 hga_14 hp_15 hgm_16 hga_17 hcall_1 hp_21 hgm_22 hcall_2 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt15
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_percolator_py_Percolator_removefilter_wp.2.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 rt15 rt18 rt21 rt22 rt26 g1 arg1 g3 call5 a10 arg0 a12 a14 m16 .null a19 call20 m23 .null call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 hp_13 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_26

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_poll_subprocess_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rpcclt" (a2)) →
    (1 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt k_2 k_4 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_poll_subprocess_wp.2.1) P (concreteOM P) f rt rt1 k_2 k_4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 hp_3

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (rt20 : Rt) (rt30 : Rt) (k_6 : Val) (k_8 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (m8 : Val) (call10 : Val) (a13 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (a26 : Val) (arg1 : Val) (a28 : Val) (call29 : Val) (g31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_runcode_code k_6 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tkconsole" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "executing" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "checklinecache" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead (rt11) (arg0) "debugger" (a13)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead (rt11) (arg0) "tkconsole" (a15)) →
    (ConcreteMethodRead (rt11) (a15) "beginexecuting" (m17)) →
    (ConcreteExtCall ext (m17) ((withSelf (.null) [])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (a13) true) →
    (ConcreteTruthy (rt20) (a13) true) →
    (ConcreteAttrRead (rt20) (a13) "run" (a26)) →
    (ConcreteAttrRead (rt20) (arg0) "locals" (a28)) →
    (ConcreteExtCall ext (a26) ((withSelf (.null) [arg1, a28])) ([]) (rt20) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteGlobalRead (rt30) f "use_subprocess" (g31)) →
    (ConcreteTruthy (rt30) (g31) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 40) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt11 rt20 rt30 k_6 k_8 arg0 a2 a4 m8 call10 a13 a15 m17 call19 a26 arg1 a28 call29 g31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 htr_4 hgm_5 hcall_0 hp_9 hga_10 hp_11 hga_12 hgm_13 hcall_1 hp_17 htr_18 htr_19 hga_20 hga_21 hcall_2 hp_25 hlg_26 htr_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt32 := rt30
  let rt34 := rt32
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_runcode_wp.2.2.2.2.2.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt7 rt11 rt12 rt14 rt16 rt20 rt22 rt24 rt25 rt27 rt30 rt32 rt34 k_6 k_8 arg0 a2 a4 m8 .null call10 a13 a15 m17 .null call19 a26 arg1 a28 call29 g31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_27)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_runcommand_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tkconsole" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "executing" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display_executing_dialog" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (Val.int 0) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt11 arg0 a2 a4 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 htr_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedInterpreter_runcommand_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt7 rt11 arg0 a2 a4 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedUndoDelegator_delete_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "delegate" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "compare" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, .str "<", .str "iomark"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    (ConcreteAttrRead (rt7) (arg0) "delegate" (a11)) →
    (ConcreteMethodRead (rt7) (a11) "bell" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [])) ([]) (rt7) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt7 rt16 arg0 a2 m4 arg1 call6 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 htr_8 hga_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedUndoDelegator_delete_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt16 arg0 a2 m4 .null arg1 call6 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedUndoDelegator_insert_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "delegate" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "compare" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, .str "<", .str "iomark"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    (ConcreteAttrRead (rt7) (arg0) "delegate" (a11)) →
    (ConcreteMethodRead (rt7) (a11) "bell" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [])) ([]) (rt7) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt7 rt16 arg0 a2 m4 arg1 call6 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 htr_8 hga_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_ModifiedUndoDelegator_insert_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt16 arg0 a2 m4 .null arg1 call6 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShellEditorWindow_clear_breakpoint_event_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "io" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "filename" (a6)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "bell" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt13 arg0 a2 a4 a6 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hga_4 hp_5 htr_6 hgm_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShellEditorWindow_clear_breakpoint_event_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt8 rt9 rt13 arg0 a2 a4 a6 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShellEditorWindow_color_breakpoint_text_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "io" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShellEditorWindow_color_breakpoint_text_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (a14 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_ResetFont_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "ResetFont" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead (rt12) (arg0) "shell_sidebar" (a14)) →
    (a14 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hga_13 hp_14
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_ResetFont_wp.2.1) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 cf2 g3 dv5 arg0 sup7 sa9 call11 a14 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt23 : Rt) (rt30 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (g13 : Val) (a18 : Val) (m20 : Val) (call22 : Val) (m27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_begin_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "mark_set" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.str "iomark", .str "insert"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "resetoutput" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "use_subprocess" (g13)) →
    (ConcreteTruthy (rt12) (g13) true) →
    (1 < f.fast.size) →
    (ConcreteAttrRead (rt12) (arg0) "interp" (a18)) →
    (ConcreteMethodRead (rt12) (a18) "start_subprocess" (m20)) →
    (ConcreteExtCall ext (m20) ((withSelf (.null) [])) ([]) (rt12) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt23) (call22) false) →
    (ConcreteMethodRead (rt23) (arg0) "close" (m27)) →
    (ConcreteExtCall ext (m27) ((withSelf (.null) [])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 34) f none rt = .ok (.bool false) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt7 rt12 rt23 rt30 arg0 a2 m4 call6 m9 call11 g13 a18 m20 call22 m27 call29 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hlg_12 htr_13 hp_14 hga_15 hgm_16 hcall_2 hp_20 hp_21 htr_22 hgm_23 hcall_3 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt14 := rt12
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt25 := rt23
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_begin_wp.2.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt8 rt12 rt14 rt16 rt17 rt19 rt23 rt25 rt26 rt30 arg0 a2 m4 .null call6 m9 .null call11 g13 a18 m20 .null call22 m27 .null call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) hp_14 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_27

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (a10 : Val) (callkw12 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_close_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "executing" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "messagebox" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "askokcancel" (a8)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a10)) →
    (kwNames (k_4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw11 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a8) ((withSelf (.null) [.str "Kill?", .str "Your program is still running!\n Do you want to kill it?", .str "ok", a10])) (kw11) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (((((if pyIs (rt13) (callkw12) (.bool false) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (.str "cancel") { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt13 k_4 arg0 a2 g5 a8 a10 callkw12 kw11 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hga_4 hga_5 hp_6 hcall_0 hp_10 hp_11 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_close_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt7 rt9 rt13 k_4 arg0 a2 g5 a8 a10 callkw12 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (k_1 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_open_stack_viewer_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "interp" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "rpcclt" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "interp" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "remote_stack_viewer" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt13 k_1 k_4 arg0 a2 a4 a8 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 htr_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_open_stack_viewer_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt7 rt9 rt13 k_1 k_4 arg0 a2 a4 a8 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_rmenu_check_cut_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "compare" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str "sel.first", .str "<", .str "iomark"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.str "disabled") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt9 cf2 arg0 a4 m6 call8 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 htr_10
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_rmenu_check_cut_wp.1) P (concreteOMExt P ext) f rt rt3 rt5 rt9 rt11 cf2 arg0 a4 m6 .null call8 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (rt19 : Rt) (rt21 : Rt) (rt26 : Rt) (rt37 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (g7 : Val) (callkw10 : Val) (m13 : Val) (m16 : Val) (arg1 : Val) (call18 : Val) (call20 : Val) (m23 : Val) (call25 : Val) (a30 : Val) (a32 : Val) (m34 : Val) (call36 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_show_warning_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "interp" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "tkconsole" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "width" (a6)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "TextWrapper" (g7)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g7) ((withSelf (.null) [a6, Val.int 8, .bool true])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt11) (.str "\n") "join" (m13)) →
    (ConcreteMethodRead (rt11) (callkw10) "wrap" (m16)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [arg1])) ([]) (rt11) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [call18])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt21) (call20) "endswith" (m23)) →
    (ConcreteExtCall ext (m23) ((withSelf (.null) [.str "\n"])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteTruthy (rt26) (call25) true) →
    (ConcreteAttrRead (rt26) (arg0) "per" (a30)) →
    (ConcreteAttrRead (rt26) (a30) "bottom" (a32)) →
    (ConcreteMethodRead (rt26) (a32) "insert" (m34)) →
    (ConcreteExtCall ext (m34) ((withSelf (.null) [.str "iomark linestart", call20, .str "stderr"])) ([]) (rt26) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 39) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt11 rt19 rt21 rt26 rt37 k_1 arg0 a2 a4 a6 g7 callkw10 m13 m16 arg1 call18 call20 m23 call25 a30 a32 m34 call36 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hga_4 hp_5 hlg_6 hp_7 hcall_0 hp_11 hp_12 hgm_13 hgm_14 hcall_1 hp_18 hcall_2 hp_22 hp_23 hgm_24 hcall_3 hp_28 htr_29 hga_30 hga_31 hgm_32 hcall_4 hp_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt12 := rt11
  let rt15 := rt12
  let rt22 := rt21
  let rt28 := rt26
  let rt29 := rt28
  let rt31 := rt29
  let rt33 := rt31
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_show_warning_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt8 rt11 rt12 rt15 rt19 rt21 rt22 rt26 rt28 rt29 rt31 rt33 rt37 k_1 arg0 a2 a4 a6 g7 callkw10 m13 .null m16 .null arg1 call18 call20 m23 .null call25 a30 a32 m34 .null call36 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_28 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_36

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (rt18 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (a10 : Val) (callkw12 : Val) (m15 : Val) (call17 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_toggle_debugger_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "executing" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "messagebox" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "showerror" (a8)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a10)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw11 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a8) ((withSelf (.null) [.str "Don't debug now", .str "You can only toggle the debugger when idle", a10])) (kw11) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (arg0) "set_debugger_indicator" (m15)) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.str "break") { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt13 rt18 k_2 arg0 a2 g5 a8 a10 callkw12 m15 call17 kw11 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hga_4 hga_5 hp_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_PyShell_toggle_debugger_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt7 rt9 rt13 rt14 rt18 k_2 arg0 a2 g5 a8 a10 callkw12 m15 .null call17 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (k_1 : Val) (arg4 : Val) (m2 : Val) (g4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (callkw7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_idle_showwarning_code k_1)) →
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
    (arg4 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) "write" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "idle_formatwarning" (g4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g4) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg5])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [callkw7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg4) "write" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [.str ">>> "])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt8 rt10 rt15 k_1 arg4 m2 g4 arg0 arg1 arg2 arg3 arg5 callkw7 call9 m12 call14 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hlg_8 hp_9 hcall_0 hp_13 hcall_1 hp_17 hgm_18 hcall_2 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17bh.w17bh_Lib_idlelib_pyshell_py_idle_showwarning_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt8 rt10 rt11 rt15 k_1 arg4 m2 .null g4 arg0 arg1 arg2 arg3 arg5 callkw7 call9 m12 .null call14 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_pyshell_py_PyShell_rmenu_check_paste_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "compare" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str "insert", .str "<", .str "iomark"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.str "disabled") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt9 cf2 arg0 a4 m6 call8 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 htr_10
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_pyshell_py_PyShell_rmenu_check_paste_wp.2.1) P (concreteOMExt P ext) f rt rt3 rt5 rt9 rt11 cf2 arg0 a4 m6 .null call8 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt21 : Rt) (k_2 : Val) (k_4 : Val) (k_8 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (m16 : Val) (a19 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_query_py_HelpSource_path_ok_code k_2 k_4 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "path" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (call6) "strip" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt12) (call11) false) →
    (ConcreteMethodRead (rt12) (arg0) "showerror" (m16)) →
    (ConcreteAttrRead (rt12) (arg0) "path_error" (a19)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [.str "no help file path specified.", a19])) ([]) (rt12) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt7 rt12 rt21 k_2 k_4 k_8 arg0 a2 m4 call6 m9 call11 m16 a19 call20 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hp_12 htr_13 hgm_14 hga_15 hcall_2 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_query_py_HelpSource_path_ok_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt8 rt12 rt14 rt15 rt18 rt21 k_2 k_4 k_8 arg0 a2 m4 .null call6 m9 .null call11 m16 .null a19 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (g12 : Val) (a15 : Val) (a17 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_RPCProxy___getattr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_RPCProxy__methods" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_RPCProxy__methods" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "get" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (ConcreteGlobalRead (rt9) f "MethodProxy" (g12)) →
    (ConcreteAttrRead (rt9) (arg0) "sockio" (a15)) →
    (ConcreteAttrRead (rt9) (arg0) "oid" (a17)) →
    (ConcreteExtCall ext (g12) ((withSelf (.null) [a15, a17, arg1])) ([]) (rt9) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt9 rt19 arg0 a2 a4 m6 arg1 call8 g12 a15 a17 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 htr_10 hlg_11 hga_12 hga_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt9
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_RPCProxy___getattr___wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt9 rt11 rt13 rt14 rt16 rt19 arg0 a2 a4 m6 .null arg1 call8 g12 a15 a17 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt18 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (m15 : Val) (arg2 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO__getresponse_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "_getresponse:myseq:", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "threading" (g6)) →
    (ConcreteAttrRead (rt5) (g6) "current_thread" (a9)) →
    (ConcreteExtCall ext (a9) ((withSelf (.null) [])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead (rt11) (arg0) "sockthread" (a13)) →
    (((((if pyIs (rt11) (call10) (a13) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteMethodRead (rt11) (arg0) "pollresponse" (m15)) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [arg1, arg2])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (call17 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 27) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt5 rt11 rt18 arg0 m2 arg1 call4 g6 a9 call10 a13 m15 arg2 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hlg_8 hga_9 hcall_1 hp_13 hga_14 hp_15 hgm_16 hcall_2 hp_20 hp_21 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO__getresponse_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt14 rt18 arg0 m2 .null arg1 call4 g6 a9 call10 a13 m15 .null arg2 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 hp_21 hp_22

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (a12 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO__proxify_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "RemoteProxy" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "RPCProxy" (g9)) →
    (ConcreteAttrRead (rt6) (arg1) "oid" (a12)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, a12])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt6 rt14 g1 arg1 g3 call5 g9 arg0 a12 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO__proxify_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 g1 arg1 g3 call5 g9 arg0 a12 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_debug_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debugging" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_debug_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (callkw5 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_mainloop_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getresponse" (m2)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.none, .float (UInt64.ofNat 4587366580439587226)])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 k_2 arg0 m2 callkw5 kw4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hp_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_mainloop_wp.1) P (concreteOMExt P ext) f rt rt1 rt6 k_2 arg0 m2 .null callkw5 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) hp_2 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_pollmessage_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pollpacket" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (call4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt5 k_2 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_rpc_py_SocketIO_pollmessage_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 k_2 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (arg4 : Val) (m2 : Val) (g4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (call6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_idle_showwarning_subproc_code)) →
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
    (arg4 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) "write" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "idle_formatwarning" (g4)) →
    (ConcreteExtCall ext (g4) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt7 rt9 arg4 m2 g4 arg0 arg1 arg2 arg3 arg5 call6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hlg_8 hcall_0 hp_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_idle_showwarning_subproc_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 arg4 m2 .null g4 arg0 arg1 arg2 arg3 arg5 call6 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (g3 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_uninstall_recursionlimit_wrappers_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "setrecursionlimit" (a6)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a6, .str "__wrapped__", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt8 g1 g3 a6 call7 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hga_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_run_py_uninstall_recursionlimit_wrappers_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt8 rt10 g1 g3 a6 call7
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (k_6 : Val) (arg0 : Val) (a2 : Val) (arg3 : Val) (m4 : Val) (g6 : Val) (arg2 : Val) (call8 : Val) (res10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchengine_py_SearchEngine_report_error_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "error_handler" (a2)) →
    (a2 ≠ .none) →
    (arg3 = .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "error_handler" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g6)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp (rt9) 0 ((.str "Error: ")) ((call8)) (res10)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [res10, arg3])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt9 rt13 k_6 arg0 a2 arg3 m4 g6 arg2 call8 res10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hp_5 hgm_6 hlg_7 hcall_0 hp_11 hbo_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchengine_py_SearchEngine_report_error_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 rt11 rt13 k_6 arg0 a2 arg3 m4 .null g6 arg2 call8 res10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 hp_5 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchengine_py_get_selection_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "index" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "sel.first"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "index" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [.str "sel.last"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt10) (call4) true) →
    (ConcreteTruthy (rt10) (call9) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (.ref (rt10).heap.size) { { rt10 with heap := (rt10).heap.push (.tuple ([call4, call9] : List Val).toArray) } with pyRecursionRemaining := ({ rt10 with heap := (rt10).heap.push (.tuple ([call4, call9] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt5 rt10 arg0 m2 call4 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hp_12 htr_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17bi.w17bi_Lib_idlelib_searchengine_py_get_selection_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 arg0 m2 .null call4 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_stackviewer_py_StackTreeItem_get_stack_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg1) false) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hp_3
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_stackviewer_py_StackTreeItem_get_stack_wp.2.1) P (concreteOM P) f rt rt2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) hp_3

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (rt20 : Rt) (rt29 : Rt) (rt33 : Rt) (rt35 : Rt) (rt39 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (m15 : Val) (a18 : Val) (call19 : Val) (a22 : Val) (m24 : Val) (a27 : Val) (call28 : Val) (g30 : Val) (dv32 : Val) (sup34 : Val) (sa36 : Val) (call38 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_OnHoverTooltipBase___del___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "anchor_widget" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "unbind" (m6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_id1" (a9)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str "<Enter>", a9])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead (rt11) (arg0) "anchor_widget" (a13)) →
    (ConcreteMethodRead (rt11) (a13) "unbind" (m15)) →
    (ConcreteAttrRead (rt11) (arg0) "_id2" (a18)) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [.str "<Leave>", a18])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrRead (rt20) (arg0) "anchor_widget" (a22)) →
    (ConcreteMethodRead (rt20) (a22) "unbind" (m24)) →
    (ConcreteAttrRead (rt20) (arg0) "_id3" (a27)) →
    (ConcreteExtCall ext (m24) ((withSelf (.null) [.str "<Button>", a27])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteGlobalRead (rt29) f "super" (g30)) →
    (cellGet (cf2) (rt29) = .ok dv32 rt33) →
    (dv32 ≠ .null) →
    (ConcreteExtCall ext (g30) ((if (29 &&& 2 != 0) || (g30 == .cls "super") then [dv32, arg0] else [])) ([]) (rt33) (rt35) (sup34)) →
    (ConcreteAttrRead (rt35) (sup34) "__del__" (sa36)) →
    (ConcreteExtCall ext (sa36) ((withSelf (.null) [])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 36) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt11 rt20 rt29 rt33 rt35 rt39 cf2 arg0 a4 m6 a9 call10 a13 m15 a18 call19 a22 m24 a27 call28 g30 dv32 sup34 sa36 call38 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hga_6 hcall_0 hp_10 hga_11 hgm_12 hga_13 hcall_1 hp_17 hga_18 hgm_19 hga_20 hcall_2 hp_24 hlg_25 hp_26 hp_27 hcall_3 hga_29 hcall_4 hp_33
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt8 := rt5
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt21 := rt20
  let rt23 := rt21
  let rt26 := rt23
  let rt31 := rt29
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_OnHoverTooltipBase___del___wp.1) P (concreteOMExt P ext) f rt rt3 rt5 rt8 rt11 rt12 rt14 rt17 rt20 rt21 rt23 rt26 rt29 rt31 rt33 rt35 rt37 rt39 cf2 arg0 a4 m6 .null a9 call10 a13 m15 .null a18 call19 a22 m24 .null a27 call28 g30 dv32 sup34 sa36 call38 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) hp_26 hp_27 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_33

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_3 : Val) (k_8 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_TooltipBase_showtip_code k_3 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tipwindow" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P f rt k_3 k_8 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_idlelib_tooltip_py_TooltipBase_showtip_wp.2) P (concreteOM P) f rt rt1 rt4 k_3 k_8 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Misc_destroy_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_tclCommands" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Misc_destroy_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable___del___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_tk" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py_Variable___del___wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__cnfmerge_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt6 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__cnfmerge_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (g5 : Val) (g7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__get_default_root_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_support_default_root" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_default_root" (g5)) →
    (g5 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_default_root" (g7)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (g7) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt g1 g5 g7 h0 hc hip hst hown hrec hexc hlg_0 htr_1 hlg_2 hp_3 hlg_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__get_default_root_wp.2.2.1) P (concreteOM P) f rt rt2 rt4 rt6 rt8 g1 g5 g7
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt16 : Rt) (rt22 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (g19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__stringify_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g5)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "isinstance" (g11)) →
    (ConcreteGlobalRead (rt8) f "bytes" (g13)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [arg0, g13])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    (ConcreteGlobalRead (rt16) f "str" (g19)) →
    (ConcreteExtCall ext (g19) ((withSelf (.null) [arg0, .str "latin1"])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt22) (call21) false) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 31) f none rt = .ok (.str "{}") { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt8 rt16 rt22 g1 arg0 g3 g5 call7 g11 g13 call15 g19 call21 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hlg_16 hcall_2 hp_20 hp_21 htr_22 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17bj.w17bj_Lib_tkinter___init___py__stringify_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 g1 arg0 g3 g5 call7 g11 g13 call15 g19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_22) hp_23

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (res11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Canvas_find_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "find"] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg1)) (res11)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [res11])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "find"] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt14 rt16 k_2 arg0 m2 a5 m7 a10 arg1 res11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hbo_6 hcall_0 hp_10 hcall_1 hp_14 htr_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([a10, .str "find"] : List Val).toArray) }
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Canvas_find_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 rt18 k_2 arg0 m2 .null a5 m7 .null a10 arg1 res11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt15 : Rt) (rt19 : Rt) (cf2 : Val) (arg2 : Val) (m4 : Val) (call6 : Val) (g10 : Val) (dv12 : Val) (arg0 : Val) (sup14 : Val) (sa16 : Val) (arg1 : Val) (call18 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Checkbutton__setup_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "get" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.str "name"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    (ConcreteGlobalRead (rt7) f "super" (g10)) →
    (cellGet (cf2) (rt7) = .ok dv12 rt13) →
    (dv12 ≠ .null) →
    (ConcreteExtCall ext (g10) ((if (25 &&& 2 != 0) || (g10 == .cls "super") then [dv12, arg0] else [])) ([]) (rt13) (rt15) (sup14)) →
    (ConcreteAttrRead (rt15) (sup14) "_setup" (sa16)) →
    (ConcreteExtCall ext (sa16) ((withSelf (.null) [arg1, arg2])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt7 rt13 rt15 rt19 cf2 arg2 m4 call6 g10 dv12 arg0 sup14 sa16 arg1 call18 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 htr_11 hlg_12 hp_13 hp_14 hcall_1 hga_16 hcall_2 hp_20
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt9 := rt7
  let rt11 := rt9
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Checkbutton__setup_wp.2.1) P (concreteOMExt P ext) f rt rt3 rt7 rt9 rt11 rt13 rt15 rt17 rt19 cf2 arg2 m4 .null call6 g10 dv12 arg0 sup14 sa16 arg1 call18 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) hp_13 hp_14 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Listbox_curselection_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10, .str "curselection"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt12 rt14 k_2 arg0 m2 a5 m7 a10 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hgm_3 hga_4 hcall_0 hp_8 hcall_1 hp_12 htr_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Listbox_curselection_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 k_2 arg0 m2 .null a5 m7 .null a10 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (rt15 : Rt) (arg3 : Val) (arg2 : Val) (arg0 : Val) (m6 : Val) (g8 : Val) (a11 : Val) (arg1 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__configure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (arg2 = .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getconfigure" (m6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_flatten" (g8)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a11)) →
    (ConcreteExtCall ext (g8) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a11, arg1] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt13 rt15 arg3 arg2 arg0 m6 g8 a11 arg1 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 htr_5 hp_6 hgm_7 hlg_8 hga_9 hcall_0 hp_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt9 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__configure_wp.2.2.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 rt10 rt13 rt15 arg3 arg2 arg0 m6 .null g8 a11 arg1 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_5) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__displayof_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "-displayof", arg1] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "-displayof", arg1] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P f rt k_2 arg1 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__displayof_wp.2.1) P (concreteOM P) f rt rt2 k_2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt28 : Rt) (rt33 : Rt) (k_2 : Val) (k_5 : Val) (g1 : Val) (arg3 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (arg4 : Val) (call12 : Val) (g16 : Val) (a19 : Val) (a21 : Val) (m23 : Val) (arg1 : Val) (a26 : Val) (arg2 : Val) (call27 : Val) (a30 : Val) (callkw32 : Val) (kw31 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__grid_configure_code k_2 k_5)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg3, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteMethodRead (rt6) (arg0) "_options" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [arg3, arg4])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt13) (call12) false) →
    (ConcreteGlobalRead (rt13) f "_splitdict" (g16)) →
    (ConcreteAttrRead (rt13) (arg0) "tk" (a19)) →
    (ConcreteAttrRead (rt13) (arg0) "tk" (a21)) →
    (ConcreteMethodRead (rt13) (a21) "call" (m23)) →
    (ConcreteAttrRead (rt13) (arg0) "_w" (a26)) →
    (ConcreteExtCall ext (m23) ((withSelf (.null) [.str "grid", arg1, a26, arg2])) ([]) (rt13) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteAttrRead (rt28) (arg0) "_gridconvvalue" (a30)) →
    (kwNames (k_5) (rt28) = .ok kw31 (rt28)) →
    (ConcreteExtCall ext (g16) ((withSelf (.null) [a19, call27, a30])) (kw31) (rt28) (rt33) (callkw32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 33) f none rt = .ok (callkw32) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt6 rt13 rt28 rt33 k_2 k_5 g1 arg3 g3 call5 arg0 m10 arg4 call12 g16 a19 a21 m23 arg1 a26 arg2 call27 a30 callkw32 kw31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hgm_12 hcall_1 hp_16 hp_17 htr_18 hlg_19 hga_20 hga_21 hgm_22 hga_23 hcall_2 hp_27 hga_28 hp_29 hcall_3 hp_33
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  let rt17 := rt15
  let rt18 := rt17
  let rt20 := rt18
  let rt22 := rt20
  let rt25 := rt22
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__grid_configure_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 rt18 rt20 rt22 rt25 rt28 rt29 rt33 k_2 k_5 g1 arg3 g3 call5 arg0 m10 .null arg4 call12 g16 a19 a21 m23 .null arg1 a26 arg2 call27 a30 callkw32 kw31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_28) hp_29 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_33

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__gridconvvalue_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_tkinter" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "Tcl_Obj" (a8)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, a8] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (arg1) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt10 g1 arg1 g3 g5 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hga_4 hcall_0 hp_8 htr_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__gridconvvalue_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 g1 arg1 g3 g5 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__root_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "master" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__root_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) hp_3

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__windowingsystem_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_root" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (call4) "_windowingsystem_cached" (a7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (a7) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc__windowingsystem_wp.1) P (concreteOMExt P ext) f rt rt1 rt5 rt6 arg0 m2 .null call4 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (arg2 : Val) (res1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_event_add_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "add", arg1] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg2)) (res1)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "add", arg1] : List Val).toArray) }) (arg0) "tk" (a4)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "add", arg1] : List Val).toArray) }) (a4) "call" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [res1])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "add", arg1] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt9 arg1 arg2 res1 arg0 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hp_4 hga_5 hgm_6 hcall_0 hp_10
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "add", arg1] : List Val).toArray) }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_event_add_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 arg1 arg2 res1 arg0 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (arg2 : Val) (res1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_event_delete_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "delete", arg1] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg2)) (res1)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "delete", arg1] : List Val).toArray) }) (arg0) "tk" (a4)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "delete", arg1] : List Val).toArray) }) (a4) "call" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [res1])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "delete", arg1] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt9 arg1 arg2 res1 arg0 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hp_4 hga_5 hgm_6 hcall_0 hp_10
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "event", .str "delete", arg1] : List Val).toArray) }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_event_delete_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 arg1 arg2 res1 arg0 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg3 : Val) (call4 : Val) (res6 : Val) (arg1 : Val) (arg2 : Val) (res8 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_winfo_containing_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_displayof" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteBinOp (rt5) 0 ((k_1)) ((call4)) (res6)) →
    (ConcreteBinOp ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) 0 ((res6)) ((.ref (rt5).heap.size)) (res8)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (arg0) "tk" (a11)) →
    (ConcreteMethodRead ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (a11) "call" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [res8])) ([]) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt16) (call15) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 rt16 k_1 arg0 m2 arg3 call4 res6 arg1 arg2 res8 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hbo_9 hbo_10 hp_11 hga_12 hgm_13 hcall_1 hp_17 hp_18 htr_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := { rt7 with heap := (rt7).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_winfo_containing_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt16 rt18 k_1 arg0 m2 .null arg3 call4 res6 arg1 arg2 res8 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_19)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt24 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (arg2 : Val) (call12 : Val) (res14 : Val) (res16 : Val) (a19 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_winfo_pathname_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteMethodRead (rt6) (arg0) "_displayof" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [arg2])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteBinOp (rt13) 0 ((k_1)) ((call12)) (res14)) →
    (ConcreteBinOp ({ rt13 with heap := (rt13).heap.push (.tuple ([arg1] : List Val).toArray) }) 0 ((res14)) ((.ref (rt13).heap.size)) (res16)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead ({ rt13 with heap := (rt13).heap.push (.tuple ([arg1] : List Val).toArray) }) (arg0) "tk" (a19)) →
    (ConcreteMethodRead ({ rt13 with heap := (rt13).heap.push (.tuple ([arg1] : List Val).toArray) }) (a19) "call" (m21)) →
    (ConcreteExtCall ext (m21) ((withSelf (.null) [res16])) ([]) ({ rt13 with heap := (rt13).heap.push (.tuple ([arg1] : List Val).toArray) }) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt6 rt13 rt24 k_1 g1 arg1 g3 call5 arg0 m10 arg2 call12 res14 res16 a19 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 hbo_15 hbo_16 hp_17 hga_18 hgm_19 hcall_2 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  let rt17 := { rt15 with heap := (rt15).heap.push (.tuple ([arg1] : List Val).toArray) }
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Misc_winfo_pathname_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 rt18 rt20 rt24 k_1 g1 arg1 g3 call5 arg0 m10 .null arg2 call12 res14 res16 a19 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_23

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (res11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_PanedWindow_proxy_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "proxy"] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg1)) (res11)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [res11])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "proxy"] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt14 rt16 k_2 arg0 m2 a5 m7 a10 arg1 res11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hbo_6 hcall_0 hp_10 hcall_1 hp_14 htr_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([a10, .str "proxy"] : List Val).toArray) }
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_PanedWindow_proxy_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 rt18 k_2 arg0 m2 .null a5 m7 .null a10 arg1 res11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (res11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_PanedWindow_sash_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "sash"] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg1)) (res11)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [res11])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "sash"] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt14 rt16 k_2 arg0 m2 a5 m7 a10 arg1 res11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hbo_6 hcall_0 hp_10 hcall_1 hp_14 htr_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([a10, .str "sash"] : List Val).toArray) }
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_PanedWindow_sash_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 rt18 k_2 arg0 m2 .null a5 m7 .null a10 arg1 res11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (arg2 : Val) (a6 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_PhotoImage_put_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a2)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, .str "put", arg1] : List Val).toArray) }) (arg2) false) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, .str "put", arg1] : List Val).toArray) }) (arg0) "tk" (a6)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, .str "put", arg1] : List Val).toArray) }) (a6) "call" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, .str "put", arg1] : List Val).toArray) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt11 k_3 k_4 arg0 a2 arg1 arg2 a6 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 htr_5 hga_6 hgm_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := { rt1 with heap := (rt1).heap.push (.tuple ([a2, .str "put", arg1] : List Val).toArray) }
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_PhotoImage_put_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt11 k_3 k_4 arg0 a2 arg1 arg2 a6 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (res11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Spinbox_scan_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "scan"] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg1)) (res11)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [res11])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "scan"] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt14 rt16 k_2 arg0 m2 a5 m7 a10 arg1 res11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hbo_6 hcall_0 hp_10 hcall_1 hp_14 htr_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([a10, .str "scan"] : List Val).toArray) }
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Spinbox_scan_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 rt18 k_2 arg0 m2 .null a5 m7 .null a10 arg1 res11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (m7 : Val) (a10 : Val) (arg1 : Val) (res11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Spinbox_selection_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getints" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tk" (a5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "call" (m7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_w" (a10)) →
    (ConcreteBinOp ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "selection"] : List Val).toArray) }) 0 ((.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) ((arg1)) (res11)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [res11])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a10, .str "selection"] : List Val).toArray) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt14 rt16 k_2 arg0 m2 a5 m7 a10 arg1 res11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hgm_4 hga_5 hbo_6 hcall_0 hp_10 hcall_1 hp_14 htr_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt6
  let rt12 := { rt9 with heap := (rt9).heap.push (.tuple ([a10, .str "selection"] : List Val).toArray) }
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17bk.w17bk_Lib_tkinter___init___py_Spinbox_selection_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt9 rt12 rt14 rt16 rt18 k_2 arg0 m2 .null a5 m7 .null a10 arg1 res11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec)))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, b_67_thm⟩⟩⟩⟩⟩⟩⟩

def shard37_bridge_count : Nat := 68
def shard37_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard37_bridge_thm : shard37_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-37"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["libBridgesExt_shard_37"]
    statement := "Concrete ObjModel bridges for 68 real Lib functions (17 pure concreteOM, 51 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt37.lean"
    status := .proven
    prop := ``shard37_bridge_spec
    thm := some ``shard37_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt37
