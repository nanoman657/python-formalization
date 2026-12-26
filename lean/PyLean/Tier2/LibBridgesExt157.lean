import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave21y
import PyLean.Bytecode.Wave21z
import PyLean.Bytecode.Wave22a

/-!
PyLean.Tier2.LibBridgesExt157 — Auto-generated ConcreteBridgeExt2 Shards (Shard 157, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt157

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21y.w21y_Lib_email_feedparser_py_FeedParser__parse_headers_L472_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "enumerate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave21y.w21y_Lib_email_feedparser_py_FeedParser__parse_headers_L472_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (k_7 : Val) (k_10 : Val) (arg20 : Val) (fnobj2 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21y.w21y_Lib_email_feedparser_py_FeedParser__parsegen_L218_code k_7 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[20]? = some arg20) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg20)) } = rt1) →
    (20 < f.fast.size) →
    (getFunc f.funcobj (rt1) = .ok fnobj2 (rt1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .ok (.ref (rt1).heap.size) (returnGenRt P (PyLean.Bytecode.Wave21y.w21y_Lib_email_feedparser_py_FeedParser__parsegen_L218_code k_7 k_10) { f with instrPtr := 1, fast := (f.fast).setIfInBounds 20 (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) } [] [entryFrame] fnobj2 (rt1))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt1 k_7 k_10 arg20 fnobj2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3
  have hw := (PyLean.Bytecode.Wave21y.w21y_Lib_email_feedparser_py_FeedParser__parsegen_L218_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_7 k_10 arg20 fnobj2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21y.w21y_Lib_email_feedparser_py_FeedParser__pop_message_L210_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_msgstack" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "pop" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "_msgstack" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    (ConcreteAttrWrite (rt7) (rt12) (arg0) "_cur" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call6) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt7 rt12 arg0 a2 m4 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 htr_9 hsa_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave21y.w21y_Lib_email_feedparser_py_FeedParser__pop_message_L210_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt12 arg0 a2 m4 .null call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21y.w21y_Lib_email_generator_py_Generator__new_buffer_L143_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StringIO" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 5) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 g1 call3 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21y.w21y_Lib_email_generator_py_Generator__new_buffer_L143_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 g1 call3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_4

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21y.w21y_Lib_email_generator_py_Generator__write_lines_L151_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21y.w21y_Lib_email_generator_py_Generator__write_lines_L151_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_1)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21y.w21y_Lib_email_generator_py_Generator_flatten_L74_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "policy" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave21y.w21y_Lib_email_generator_py_Generator_flatten_L74_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (m6 : Val) (call8 : Val) (arg2 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__compile_re_L462_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "re" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "compile" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "encode" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "ascii"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call8, arg2])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt9 rt11 g1 a4 arg1 m6 call8 arg2 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__compile_re_L462_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 g1 a4 arg1 m6 .null call8 arg2 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__encode_L426_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "encode" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "ascii"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt5 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__encode_L426_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (cf2 : Val) (arg1 : Val) (a4 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__handle_text_L446_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "_payload" (a4)) →
    ((a4 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P f rt cf2 arg1 a4 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__handle_text_L446_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt3 cf2 arg1 a4 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) hp_5

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__new_buffer_L423_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesIO" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 5) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt4 g1 call3 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__new_buffer_L423_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 g1 call3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_4

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__write_headers_L429_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "raw_items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_BytesGenerator__write_headers_L429_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_DecodedGenerator__dispatch_L504_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "walk" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 k_1 k_2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_DecodedGenerator__dispatch_L504_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg1 : Val) (arg2 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__compile_re_L403_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "re" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "compile" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 g1 a4 arg1 arg2 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__compile_re_L403_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 g1 a4 arg1 arg2 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__dispatch_L206_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get_content_maintype" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__dispatch_L206_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_message_L359_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_new_buffer" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_message_L359_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_message_delivery_status_L338_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg1) "get_payload" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_message_delivery_status_L338_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_multipart_L269_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg1) "get_payload" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_multipart_L269_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_multipart_signed_L327_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "policy" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_multipart_signed_L327_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_text_L245_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "get_payload" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call4 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt5 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__handle_text_L245_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__make_boundary_L385_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "random" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__make_boundary_L385_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__write_L167_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_fp" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__write_L167_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__write_headers_L226_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "raw_items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_generator_py_Generator__write_headers_L226_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py_Header__normalize_L398_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteAttrErr ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_chunks" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py_Header__normalize_L398_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg1 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator___init___L547_code)) →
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
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_initial_size" (arg1) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt4 cf2 arg1 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsae_5
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator___init___L547_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg1 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_5)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt10 : Rt) (k_0 : Val) (g1 : Val) (fn3 : Val) (arg0 : Val) (call5 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator___len___L564_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sum" (g1)) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn3 rt4) →
    (ConcreteExtCall2 ext (fn3) ((withSelf (arg0) [])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "_initial_size" (a8)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call5, a8])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt4 rt6 rt10 k_0 g1 fn3 arg0 call5 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hcall_0 hp_6 hga_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator___len___L564_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 k_0 g1 fn3 arg0 call5 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (k_0 : Val) (g1 : Val) (m4 : Val) (fn6 : Val) (arg0 : Val) (call8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator___str___L568_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "EMPTYSTRING" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "join" (m4)) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn6 rt7) →
    (ConcreteExtCall2 ext (fn6) ((withSelf (arg0) [])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt7 rt9 rt11 k_0 g1 m4 fn6 arg0 call8 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hp_3 hcall_0 hp_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator___str___L568_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 k_0 g1 m4 .null fn6 arg0 call8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (cmp3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_is_onlyws_L578_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_initial_size" (a2)) →
    (ConcreteCompare 72 (a2) (Val.int 0) (cmp3)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (cmp3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (cmp3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt arg0 a2 cmp3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 htr_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_is_onlyws_L578_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 arg0 a2 cmp3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_pop_L559_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "part_count" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt4 k_1 cf2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_pop_L559_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg0 : Val) (arg1 : Val) (sl1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_pop_from_L554_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) }) (arg0) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl1)) →
    (2 < f.fast.size) →
    (ConcreteSetItem ({ { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) }).heap.push (.list ([] : List Val).toArray) }).heap.push (.slice (arg1) (.none) .none) }) (rt3) (arg0) (.ref ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) }).heap.push (.list ([] : List Val).toArray) }).heap.size) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) }).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (sl1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt3 arg0 arg1 sl1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgi_2 hp_3 hsi_4
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (.none) .none) }
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_pop_from_L554_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 arg0 arg1 sl1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_2) hp_3 (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_4)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_push_L551_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "append" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 arg2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_push_L551_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg0 m2 .null arg1 arg2 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_reset_L572_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) (k_1) (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_initial_size" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 rt2 k_1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsi_3 hsa_4
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__Accumulator_reset_L572_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 k_1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter___init___L418_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_maxlen" (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 arg2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter___init___L418_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter___str___L430_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_str" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "NL" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt7 arg0 m2 g4 call6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter___str___L430_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 arg0 m2 .null g4 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__append_chunk_L512_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_current_line" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__append_chunk_L512_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__ascii_split_L490_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__ascii_split_L490_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__maxlengths_L484_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (returnGenRt P (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__maxlengths_L484_code) { f with instrPtr := 0 } [] [entryFrame] fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }))
private theorem b_35_thm : b_35_spec := by
  intro P f rt fnobj1 h0 hc hip hst hown hrec hexc hp_0
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__maxlengths_L484_wp) P (concreteOMExt2 P HostExt2.empty) f rt fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (m7 : Val) (a10 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__str_L426_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "newline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg1) "join" (m7)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_lines" (a10)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [a10])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 arg1 m7 a10 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hga_8 hcall_1 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter__str_L426_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt12 arg0 m2 .null call4 arg1 m7 .null a10 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter_add_transition_L444_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_current_line" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "push" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str " ", .str ""])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter_add_transition_L444_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg3 : Val) (a2 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (arg2 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter_feed_L447_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) "header_encoding" (a2)) →
    ((a2 : Val) = Val.none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ascii_split" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_splitchars" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1, arg2, a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt9 arg3 a2 arg0 m4 arg1 arg2 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hgm_6 hga_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter_feed_L447_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 arg3 a2 arg0 m4 .null arg1 arg2 a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter_newline_L433_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_current_line" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py__ValueFormatter_newline_L433_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py_decode_header_L59_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave21z.w21z_Lib_email_header_py_decode_header_L59_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__apple_support_py_SystemLog_write_L22_code k_1)) →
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
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__apple_support_py_SystemLog_write_L22_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt14 : Rt) (rt25 : Rt) (rt28 : Rt) (k_0 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (callkw10 : Val) (g12 : Val) (g15 : Val) (arg2 : Val) (g17 : Val) (a20 : Val) (a22 : Val) (callkw24 : Val) (g26 : Val) (kw9 : List String) (kw23 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__apple_support_py_init_streams_L5_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SystemLog" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "stderr" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "errors" (a8)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg1, a8])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (ConcreteGlobalRead (rt11) f "sys" (g12)) →
    (ConcreteAttrWrite (rt11) (rt14) (g12) "stdout" (callkw10)) →
    (ConcreteGlobalRead (rt14) f "SystemLog" (g15)) →
    (ConcreteGlobalRead (rt14) f "sys" (g17)) →
    (ConcreteAttrRead2 (rt14) (g17) "stderr" (a20)) →
    (ConcreteAttrRead2 (rt14) (a20) "errors" (a22)) →
    (kwNames (k_0) (rt14) = .ok kw23 (rt14)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0, arg2, a22])) (kw23) (rt14) (rt25) (callkw24)) →
    (rt25.pendingExc = .null) →
    (ConcreteGlobalRead (rt25) f "sys" (g26)) →
    (ConcreteAttrWrite (rt25) (rt28) (g26) "stderr" (callkw24)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt11 rt14 rt25 rt28 k_0 g1 arg0 arg1 g3 a6 a8 callkw10 g12 g15 arg2 g17 a20 a22 callkw24 g26 kw9 kw23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hga_5 hga_6 hp_7 hcall_0 hp_11 hlg_12 hsa_13 hlg_14 hlg_15 hga_16 hga_17 hp_18 hcall_1 hp_22 hlg_23 hsa_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt21 := rt19
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__apple_support_py_init_streams_L5_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt13 rt14 rt16 rt18 rt19 rt21 rt25 rt27 rt28 k_0 g1 arg0 arg1 g3 a6 a8 callkw10 g12 g15 arg2 g17 a20 a22 callkw24 g26 kw9 kw23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__ftstring_helper_L576_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__ftstring_helper_L576_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__function_helper_L423_code k_1 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "maybe_newline" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 k_1 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__function_helper_L423_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (arg1 : Val) (arg3 : Val) (arg8 : Val) (fn4 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__str_literal_helper_L532_code k_1 k_3 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg3)) } = rt2) →
    (3 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg8)) } = rt3) →
    (8 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt3 with heap := (rt3).heap.push (.tuple ([Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn4 rt5) →
    ((setFuncAttrBody 8 (.ref (rt3).heap.size) (fn4) : RM Unit) (rt5) = .ok () rt6) →
    (4 < f.fast.size) →
    (ConcreteMethodErr (rt6) (rt8) (.str "") "join" (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 12 } (ev7) (rt8))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt1 rt2 rt3 rt5 rt6 rt8 k_1 k_3 k_4 k_5 arg1 arg3 arg8 fn4 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hgme_12
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__str_literal_helper_L532_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 rt6 rt8 k_1 k_3 k_4 k_5 arg1 arg3 arg8 fn4 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_12)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt18 : Rt) (rt20 : Rt) (rt25 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (call5 : Val) (m8 : Val) (g10 : Val) (a13 : Val) (m15 : Val) (call17 : Val) (arg1 : Val) (call19 : Val) (m22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__unparse_interpolation_value_L656_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteExtCall2 ext (call3) ((withSelf (.null) [])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt6) (call5) "set_precedence" (m8)) →
    (ConcreteGlobalRead (rt6) f "_Precedence" (g10)) →
    (ConcreteAttrRead2 (rt6) (g10) "TEST" (a13)) →
    (ConcreteMethodRead (rt6) (a13) "next" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt6) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call17, arg1])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteMethodRead (rt20) (call5) "visit" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [arg1])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt4 rt6 rt18 rt20 rt25 g1 arg0 call3 call5 m8 g10 a13 m15 call17 arg1 call19 m22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcall_1 hp_10 hp_11 hgm_12 hlg_13 hga_14 hgm_15 hcall_2 hp_19 hcall_3 hp_23 hgm_24 hcall_4 hp_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt11 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__unparse_interpolation_value_L656_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt12 rt14 rt18 rt20 rt21 rt25 g1 arg0 call3 call5 m8 .null g10 a13 m15 .null call17 arg1 call19 m22 .null call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_28

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt20 : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (m2 : Val) (callkw5 : Val) (arg1 : Val) (a8 : Val) (m12 : Val) (a15 : Val) (g16 : Val) (callkw19 : Val) (kw4 : List String) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__write_docstring_L687_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.bool false])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg1) "kind" (a8)) →
    (ConcreteCompare 88 (a8) (.str "u") (.bool false)) →
    (ConcreteMethodRead (rt6) (arg0) "_write_str_avoiding_backslashes" (m12)) →
    (ConcreteAttrRead2 (rt6) (arg1) "value" (a15)) →
    (ConcreteGlobalRead (rt6) f "_MULTI_QUOTES" (g16)) →
    (kwNames (k_3) (rt6) = .ok kw18 (rt6)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15, g16])) (kw18) (rt6) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt6 rt20 k_1 k_3 arg0 m2 callkw5 arg1 a8 m12 a15 g16 callkw19 kw4 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hcall_0 hp_7 hga_8 hcm_9 hgm_10 hga_11 hlg_12 hp_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__write_docstring_L687_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt7 rt9 rt11 rt14 rt17 rt20 k_1 k_3 arg0 m2 .null callkw5 arg1 a8 m12 .null a15 g16 callkw19 kw4 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt22 : Rt) (rt29 : Rt) (rt39 : Rt) (k_5 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (sm6 : Val) (sself7 : Val) (sm9 : Val) (sself10 : Val) (call12 : Val) (arg2 : Val) (arg1 : Val) (a17 : Val) (m19 : Val) (call21 : Val) (m26 : Val) (call28 : Val) (a31 : Val) (a35 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__write_interpolation_L661_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "delimit" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "{", .str "}"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 1) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 0) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (arg2) true) →
    (ConcreteAttrRead2 (rt13) (arg1) "str" (a17)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt13) (a17) "startswith" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "{"])) ([]) (rt13) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) false) →
    (ConcreteMethodRead (rt22) (arg0) "write" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [a17])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg1) "conversion" (a31)) →
    (ConcreteCompare 119 (a31) (.int (-1)) (.bool false)) →
    (ConcreteAttrRead2 (rt29) (arg1) "format_spec" (a35)) →
    (ConcreteTruthy (rt29) (a35) false) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [.none, .none, .none])) ([]) (rt29) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt5 rt8 rt11 rt13 rt22 rt29 rt39 k_5 arg0 m2 call4 sm6 sself7 sm9 sself10 call12 arg2 arg1 a17 m19 call21 m26 call28 a31 a35 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hls_8 hls_9 hcall_1 hp_13 htr_14 hga_15 hp_16 hgm_17 hcall_2 hp_21 htr_22 hgm_23 hcall_3 hp_27 hga_28 hcm_29 hga_30 htr_31 hcall_4 hp_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt24 := rt22
  let rt25 := rt24
  let rt30 := rt29
  let rt32 := rt30
  let rt34 := rt32
  let rt37 := rt34
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser__write_interpolation_L661_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt11 rt13 rt15 rt16 rt18 rt22 rt24 rt25 rt29 rt30 rt32 rt34 rt37 rt39 k_5 arg0 m2 .null call4 sm6 sself7 sm9 sself10 call12 arg2 arg1 a17 m19 .null call21 m26 .null call28 a31 a35 call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (k_2 : Val) (arg0 : Val) (g2 : Val) (arg2 : Val) (call4 : Val) (dv8 : Val) (m11 : Val) (fn13 : Val) (arg1 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_items_view_L74_code k_2)) →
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
    (ConcreteGlobalRead (rt1) f "len" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg2])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteCompare 88 (call4) (Val.int 1) (.bool false)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt9) (dv8) "interleave" (m11)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt9 with heap := (rt9).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt9).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [fn13, arg1, arg2])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt1 rt5 rt9 rt14 rt15 rt17 k_2 arg0 g2 arg2 call4 dv8 m11 fn13 arg1 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hcm_10 hp_11 hp_12 hgm_13 hp_14 hp_15 hcall_1 hp_19
  let rt3 := rt1
  let rt6 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_items_view_L74_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt9 rt10 rt14 rt15 rt17 k_2 arg0 g2 arg2 call4 dv8 m11 .null fn13 arg1 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) hp_14 hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt9 : Rt) (rt11 : Rt) (rt16 : Rt) (rt17 : Rt) (rt19 : Rt) (rt25 : Rt) (rt27 : Rt) (rt32 : Rt) (rt37 : Rt) (rt40 : Rt) (rt43 : Rt) (rt46 : Rt) (rt48 : Rt) (rt50 : Rt) (rt57 : Rt) (rt59 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (dv2 : Val) (m5 : Val) (callkw8 : Val) (dv10 : Val) (m13 : Val) (fn15 : Val) (dv18 : Val) (a21 : Val) (arg1 : Val) (a23 : Val) (call24 : Val) (dv26 : Val) (m29 : Val) (dv31 : Val) (m34 : Val) (call36 : Val) (callkw39 : Val) (sm41 : Val) (sself42 : Val) (sm44 : Val) (sself45 : Val) (call47 : Val) (dv49 : Val) (m52 : Val) (a55 : Val) (call56 : Val) (call58 : Val) (kw7 : List String) (kw38 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_AsyncWith_L526_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv2 rt3) →
    ((dv2 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt3) (dv2) "fill" (m5)) →
    (kwNames (k_1) (rt3) = .ok kw7 (rt3)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [.str "async with ", .bool false])) (kw7) (rt3) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt9) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt11) (dv10) "interleave" (m13)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt11 with heap := (rt11).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn15 rt16) →
    ((setFuncAttrBody 8 (.ref (rt11).heap.size) (fn15) : RM Unit) (rt16) = .ok () rt17) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt17) = .ok dv18 rt19) →
    ((dv18 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt19) (dv18) "traverse" (a21)) →
    (ConcreteAttrRead2 (rt19) (arg1) "items" (a23)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [fn15, a21, a23])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt25) = .ok dv26 rt27) →
    ((dv26 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt27) (dv26) "block" (m29)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt27) = .ok dv31 rt32) →
    ((dv31 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt32) (dv31) "get_type_comment" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [arg1])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (kwNames (k_3) (rt37) = .ok kw38 (rt37)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [call36])) (kw38) (rt37) (rt40) (callkw39)) →
    (rt40.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw39) (specialName 1) (rt40) (rt43) (some (sm41, sself42))) →
    (ConcreteExtLookupSpecial ext (callkw39) (specialName 0) (rt43) (rt46) (some (sm44, sself45))) →
    (ConcreteExtCall2 ext (sm44) ((withSelf (sself45) [])) ([]) (rt46) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt48) = .ok dv49 rt50) →
    ((dv49 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt50) (dv49) "traverse" (m52)) →
    (ConcreteAttrRead2 (rt50) (arg1) "body" (a55)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [a55])) ([]) (rt50) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm41) ((withSelf (sself42) [.none, .none, .none])) ([]) (rt57) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt1 rt3 rt9 rt11 rt16 rt17 rt19 rt25 rt27 rt32 rt37 rt40 rt43 rt46 rt48 rt50 rt57 rt59 k_1 k_2 k_3 arg0 dv2 m5 callkw8 dv10 m13 fn15 dv18 a21 arg1 a23 call24 dv26 m29 dv31 m34 call36 callkw39 sm41 sself42 sm44 sself45 call47 dv49 m52 a55 call56 call58 kw7 kw38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hp_7 hcall_0 hp_11 hp_12 hp_13 hgm_14 hp_15 hp_16 hp_17 hp_18 hga_19 hga_20 hcall_1 hp_24 hp_25 hp_26 hgm_27 hp_28 hp_29 hgm_30 hcall_2 hp_34 hp_35 hcall_3 hp_39 hls_40 hls_41 hcall_4 hp_45 hp_46 hp_47 hgm_48 hga_49 hcall_5 hp_53 hcall_6 hp_57
  let rt4 := rt3
  let rt12 := rt11
  let rt20 := rt19
  let rt22 := rt20
  let rt28 := rt27
  let rt33 := rt32
  let rt51 := rt50
  let rt54 := rt51
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_AsyncWith_L526_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt9 rt11 rt12 rt16 rt17 rt19 rt20 rt22 rt25 rt27 rt28 rt32 rt33 rt37 rt40 rt43 rt46 rt48 rt50 rt51 rt54 rt57 rt59 k_1 k_2 k_3 arg0 dv2 m5 .null callkw8 dv10 m13 .null fn15 dv18 a21 arg1 a23 call24 dv26 m29 .null dv31 m34 .null call36 callkw39 sm41 sself42 sm44 sself45 call47 dv49 m52 .null a55 call56 call58 kw7 kw38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) hp_15 hp_16 hp_17 hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) hp_28 hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 hp_35 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_39 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_40) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_41) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_45 hp_46 hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_53 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_57

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt19 : Rt) (rt22 : Rt) (rt25 : Rt) (rt27 : Rt) (rt36 : Rt) (rt43 : Rt) (rt50 : Rt) (rt55 : Rt) (rt57 : Rt) (rt64 : Rt) (rt71 : Rt) (rt73 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (res9 : Val) (a12 : Val) (res13 : Val) (m16 : Val) (call18 : Val) (sm20 : Val) (sself21 : Val) (sm23 : Val) (sself24 : Val) (call26 : Val) (a29 : Val) (m33 : Val) (call35 : Val) (m38 : Val) (a41 : Val) (call42 : Val) (m45 : Val) (a48 : Val) (call49 : Val) (m52 : Val) (fmt54 : Val) (call56 : Val) (m59 : Val) (a62 : Val) (call63 : Val) (m66 : Val) (a69 : Val) (call70 : Val) (call72 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_BinOp_L867_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "binop" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "op" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "__class__" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "__name__" (a8)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (a8) (res9)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "binop_precedence" (a12)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a12) (res9) (res13)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "require_parens" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [res13, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call18) (specialName 1) (rt19) (rt22) (some (sm20, sself21))) →
    (ConcreteExtLookupSpecial ext (call18) (specialName 0) (rt22) (rt25) (some (sm23, sself24))) →
    (ConcreteExtCall2 ext (sm23) ((withSelf (sself24) [])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteAttrRead2 (rt27) (arg0) "binop_rassoc" (a29)) →
    (ConcreteContains (rt27) (a29) (res9) false) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt27) (res13) "next" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt27) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt36) (arg0) "set_precedence" (m38)) →
    (ConcreteAttrRead2 (rt36) (arg1) "left" (a41)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [res13, a41])) ([]) (rt36) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteMethodRead (rt43) (arg0) "traverse" (m45)) →
    (ConcreteAttrRead2 (rt43) (arg1) "left" (a48)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [a48])) ([]) (rt43) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteMethodRead (rt50) (arg0) "write" (m52)) →
    (∀ sv, (res9 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res9) (.null) (rt50) (rt55) (fmt54)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [.str (String.join (([Val.str " ", fmt54, Val.str " "] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt55) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteMethodRead (rt57) (arg0) "set_precedence" (m59)) →
    (ConcreteAttrRead2 (rt57) (arg1) "right" (a62)) →
    (ConcreteExtCall2 ext (m59) ((withSelf (.null) [call35, a62])) ([]) (rt57) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteMethodRead (rt64) (arg0) "traverse" (m66)) →
    (ConcreteAttrRead2 (rt64) (arg1) "right" (a69)) →
    (ConcreteExtCall2 ext (m66) ((withSelf (.null) [a69])) ([]) (rt64) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm20) ((withSelf (sself21) [.none, .none, .none])) ([]) (rt71) (rt73) (call72)) →
    (rt73.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 76) f none rt = .ok (.none) { rt73 with pyRecursionRemaining := (rt73).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt19 rt22 rt25 rt27 rt36 rt43 rt50 rt55 rt57 rt64 rt71 rt73 arg0 a2 arg1 a4 a6 a8 res9 a12 res13 m16 call18 sm20 sself21 sm23 sself24 call26 a29 m33 call35 m38 a41 call42 m45 a48 call49 m52 fmt54 call56 m59 a62 call63 m66 a69 call70 call72 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hga_4 hga_5 hbo_6 hp_7 hga_8 hbo_9 hp_10 hgm_11 hcall_0 hp_15 hls_16 hls_17 hcall_1 hp_21 hga_22 hct_23 hp_24 hgm_25 hcall_2 hp_29 hp_30 hgm_31 hga_32 hcall_3 hp_36 hgm_37 hga_38 hcall_4 hp_42 hgm_43 hp_44 hfm_45 hcall_5 hp_49 hgm_50 hga_51 hcall_6 hp_55 hgm_56 hga_57 hcall_7 hp_61 hcall_8 hp_65
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt28 := rt27
  let rt31 := rt28
  let rt32 := rt31
  let rt37 := rt36
  let rt40 := rt37
  let rt44 := rt43
  let rt47 := rt44
  let rt51 := rt50
  let rt58 := rt57
  let rt61 := rt58
  let rt65 := rt64
  let rt68 := rt65
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_BinOp_L867_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt14 rt15 rt19 rt22 rt25 rt27 rt28 rt31 rt32 rt36 rt37 rt40 rt43 rt44 rt47 rt50 rt51 rt55 rt57 rt58 rt61 rt64 rt65 rt68 rt71 rt73 arg0 a2 arg1 a4 a6 a8 res9 a12 res13 m16 .null call18 sm20 sself21 sm23 sself24 call26 a29 m33 .null call35 m38 .null a41 call42 m45 .null a48 call49 m52 .null fmt54 call56 m59 .null a62 call63 m66 .null a69 call70 call72
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_23) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_42 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) hp_44 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_45) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_49 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_55 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_56) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_57) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_61 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_65

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt5 : Rt) (rt17 : Rt) (rt22 : Rt) (rt24 : Rt) (rt25 : Rt) (rt27 : Rt) (rt32 : Rt) (rt34 : Rt) (rt37 : Rt) (rt40 : Rt) (rt42 : Rt) (rt44 : Rt) (rt45 : Rt) (rt47 : Rt) (rt52 : Rt) (rt53 : Rt) (rt57 : Rt) (rt59 : Rt) (k_0 : Val) (k_2 : Val) (arg0 : Val) (arg4 : Val) (arg5 : Val) (dv4 : Val) (a7 : Val) (arg1 : Val) (a9 : Val) (a11 : Val) (a13 : Val) (res14 : Val) (dv16 : Val) (a19 : Val) (res20 : Val) (fn23 : Val) (dv26 : Val) (m29 : Val) (dv31 : Val) (call33 : Val) (sm35 : Val) (sself36 : Val) (sm38 : Val) (sself39 : Val) (call41 : Val) (fmt43 : Val) (dv46 : Val) (m49 : Val) (fn51 : Val) (a55 : Val) (call56 : Val) (call58 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_BoolOp_L908_code k_0 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg4)) } = rt2) →
    (4 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg5)) } = rt3) →
    (5 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv4 rt5) →
    ((dv4 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt5) (dv4) "boolops" (a7)) →
    (ConcreteAttrRead2 (rt5) (arg1) "op" (a9)) →
    (ConcreteAttrRead2 (rt5) (a9) "__class__" (a11)) →
    (ConcreteAttrRead2 (rt5) (a11) "__name__" (a13)) →
    (ConcreteBinOp2 (rt5) 26 (a7) (a13) (res14)) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt17) (dv16) "boolop_precedence" (a19)) →
    (ConcreteBinOp2 (rt17) 26 (a19) (res14) (res20)) →
    (cellSet (Val.ref (rt1).heap.size) (res20) (rt17) = .ok () rt22) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt22 with heap := (rt22).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn23 rt24) →
    ((setFuncAttrBody 8 (.ref (rt22).heap.size) (fn23) : RM Unit) (rt24) = .ok () rt25) →
    (3 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt25) = .ok dv26 rt27) →
    ((dv26 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt27) (dv26) "require_parens" (m29)) →
    (cellGet (Val.ref (rt1).heap.size) (rt27) = .ok dv31 rt32) →
    ((dv31 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [dv31, arg1])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call33) (specialName 1) (rt34) (rt37) (some (sm35, sself36))) →
    (ConcreteExtLookupSpecial ext (call33) (specialName 0) (rt37) (rt40) (some (sm38, sself39))) →
    (ConcreteExtCall2 ext (sm38) ((withSelf (sself39) [])) ([]) (rt40) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (∀ sv, (res14 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res14) (.null) (rt42) (rt44) (fmt43)) →
    (cellSet (Val.ref (rt2).heap.size) (.str (String.join (([Val.str " ", fmt43, Val.str " "] : List Val).map fun | Val.str sv => sv | _ => ""))) (rt44) = .ok () rt45) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt45) = .ok dv46 rt47) →
    ((dv46 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt47) (dv46) "interleave" (m49)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt47 with heap := (rt47).heap.push (.tuple ([Val.ref (rt2).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn51 rt52) →
    ((setFuncAttrBody 8 (.ref (rt47).heap.size) (fn51) : RM Unit) (rt52) = .ok () rt53) →
    (ConcreteAttrRead2 (rt53) (arg1) "values" (a55)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [fn51, fn23, a55])) ([]) (rt53) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm35) ((withSelf (sself36) [.none, .none, .none])) ([]) (rt57) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 62) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt1 rt2 rt3 rt5 rt17 rt22 rt24 rt25 rt27 rt32 rt34 rt37 rt40 rt42 rt44 rt45 rt47 rt52 rt53 rt57 rt59 k_0 k_2 arg0 arg4 arg5 dv4 a7 arg1 a9 a11 a13 res14 dv16 a19 res20 fn23 dv26 m29 dv31 call33 sm35 sself36 sm38 sself39 call41 fmt43 dv46 m49 fn51 a55 call56 call58 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hga_12 hga_13 hga_14 hga_15 hbo_16 hp_17 hp_18 hp_19 hga_20 hbo_21 hp_22 hp_23 hp_24 hp_25 hp_26 hp_27 hgm_28 hp_29 hp_30 hcall_0 hp_34 hls_35 hls_36 hcall_1 hp_40 hp_41 hfm_42 hp_43 hp_44 hp_45 hgm_46 hp_47 hp_48 hga_49 hcall_2 hp_53 hcall_3 hp_57
  let rt6 := rt5
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := rt12
  let rt18 := rt17
  let rt21 := rt18
  let rt28 := rt27
  let rt48 := rt47
  let rt54 := rt53
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_BoolOp_L908_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt8 rt10 rt12 rt15 rt17 rt18 rt21 rt22 rt24 rt25 rt27 rt28 rt32 rt34 rt37 rt40 rt42 rt44 rt45 rt47 rt48 rt52 rt53 rt54 rt57 rt59 k_0 k_2 arg0 arg4 arg5 dv4 a7 arg1 a9 a11 a13 res14 dv16 a19 res20 fn23 dv26 m29 .null dv31 call33 sm35 sself36 sm38 sself39 call41 fmt43 dv46 m49 .null fn51 a55 call56 call58
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) hp_22 hp_23 hp_24 hp_25 hp_26 hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) hp_29 hp_30 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_34 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_35) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_36) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_40 hp_41 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_42) hp_43 hp_44 hp_45 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) hp_47 hp_48 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_53 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_57

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_Call_L933_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "set_precedence" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_Call_L933_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_6 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_ClassDef_L391_code k_1 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "maybe_newline" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 k_1 k_6 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_ClassDef_L391_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_6 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (rt16 : Rt) (rt19 : Rt) (rt22 : Rt) (rt24 : Rt) (rt26 : Rt) (rt31 : Rt) (rt32 : Rt) (rt40 : Rt) (rt42 : Rt) (rt44 : Rt) (k_0 : Val) (k_1 : Val) (k_4 : Val) (arg0 : Val) (arg3 : Val) (fn3 : Val) (fn7 : Val) (dv10 : Val) (m13 : Val) (call15 : Val) (sm17 : Val) (sself18 : Val) (sm20 : Val) (sself21 : Val) (call23 : Val) (dv25 : Val) (m28 : Val) (fn30 : Val) (g33 : Val) (arg1 : Val) (a36 : Val) (a38 : Val) (call39 : Val) (call41 : Val) (call43 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_Dict_L784_code k_0 k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg3)) } = rt2) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    (cellSet (Val.ref (rt1).heap.size) (fn3) (rt5) = .ok () rt6) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn7 rt8) →
    ((setFuncAttrBody 8 (.ref (rt6).heap.size) (fn7) : RM Unit) (rt8) = .ok () rt9) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt9) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt11) (dv10) "delimit" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.str "{", .str "}"])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call15) (specialName 1) (rt16) (rt19) (some (sm17, sself18))) →
    (ConcreteExtLookupSpecial ext (call15) (specialName 0) (rt19) (rt22) (some (sm20, sself21))) →
    (ConcreteExtCall2 ext (sm20) ((withSelf (sself21) [])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt24) = .ok dv25 rt26) →
    ((dv25 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt26) (dv25) "interleave" (m28)) →
    ((makeFuncBody P f.globals f.builtins (k_4) : RM Val) ({ rt26 with heap := (rt26).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn30 rt31) →
    ((setFuncAttrBody 8 (.ref (rt26).heap.size) (fn30) : RM Unit) (rt31) = .ok () rt32) →
    (ConcreteGlobalRead (rt32) f "zip" (g33)) →
    (ConcreteAttrRead2 (rt32) (arg1) "keys" (a36)) →
    (ConcreteAttrRead2 (rt32) (arg1) "values" (a38)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [a36, a38])) ([]) (rt32) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [fn30, fn7, call39])) ([]) (rt40) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm17) ((withSelf (sself18) [.none, .none, .none])) ([]) (rt42) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt1 rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt16 rt19 rt22 rt24 rt26 rt31 rt32 rt40 rt42 rt44 k_0 k_1 k_4 arg0 arg3 fn3 fn7 dv10 m13 call15 sm17 sself18 sm20 sself21 call23 dv25 m28 fn30 g33 arg1 a36 a38 call39 call41 call43 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hgm_15 hcall_0 hp_19 hls_20 hls_21 hcall_1 hp_25 hp_26 hp_27 hgm_28 hp_29 hp_30 hlg_31 hga_32 hga_33 hcall_2 hp_37 hcall_3 hp_41 hcall_4 hp_45
  let rt12 := rt11
  let rt27 := rt26
  let rt34 := rt32
  let rt35 := rt34
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_Dict_L784_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt16 rt19 rt22 rt24 rt26 rt27 rt31 rt32 rt34 rt35 rt37 rt40 rt42 rt44 k_0 k_1 k_4 arg0 arg3 fn3 fn7 dv10 m13 .null call15 sm17 sself18 sm20 sself21 call23 dv25 m28 .null fn30 g33 arg1 a36 a38 call39 call41 call43
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_20) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 hp_26 hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_37 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_41 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_45

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt12 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt27 : Rt) (rt30 : Rt) (rt33 : Rt) (rt35 : Rt) (rt42 : Rt) (rt44 : Rt) (rt51 : Rt) (rt62 : Rt) (rt69 : Rt) (rt71 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val) (sm10 : Val) (sself11 : Val) (sm13 : Val) (sself14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (m24 : Val) (call26 : Val) (sm28 : Val) (sself29 : Val) (sm31 : Val) (sself32 : Val) (call34 : Val) (m37 : Val) (a40 : Val) (call41 : Val) (call43 : Val) (m48 : Val) (call50 : Val) (m53 : Val) (g55 : Val) (a58 : Val) (a60 : Val) (call61 : Val) (m64 : Val) (a67 : Val) (call68 : Val) (call70 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_Lambda_L1057_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "require_parens" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_Precedence" (g4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g4) "TEST" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a7, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call8) (specialName 1) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtLookupSpecial ext (call8) (specialName 0) (rt12) (rt15) (some (sm13, sself14))) →
    (ConcreteExtCall2 ext (sm13) ((withSelf (sself14) [])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (arg0) "write" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "lambda"])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteMethodRead (rt22) (arg0) "buffered" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call26) (specialName 1) (rt27) (rt30) (some (sm28, sself29))) →
    (ConcreteExtLookupSpecial ext (call26) (specialName 0) (rt30) (rt33) (some (sm31, sself32))) →
    (ConcreteExtCall2 ext (sm31) ((withSelf (sself32) [])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt35) (arg0) "traverse" (m37)) →
    (ConcreteAttrRead2 (rt35) (arg1) "args" (a40)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [a40])) ([]) (rt35) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm28) ((withSelf (sself29) [.none, .none, .none])) ([]) (rt42) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (((call34 : Val) == Val.null) = false) →
    (ConcreteTruthy (rt44) (call34) false) →
    (ConcreteMethodRead (rt44) (arg0) "write" (m48)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [.str ": "])) ([]) (rt44) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteMethodRead (rt51) (arg0) "set_precedence" (m53)) →
    (ConcreteGlobalRead (rt51) f "_Precedence" (g55)) →
    (ConcreteAttrRead2 (rt51) (g55) "TEST" (a58)) →
    (ConcreteAttrRead2 (rt51) (arg1) "body" (a60)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [a58, a60])) ([]) (rt51) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (ConcreteMethodRead (rt62) (arg0) "traverse" (m64)) →
    (ConcreteAttrRead2 (rt62) (arg1) "body" (a67)) →
    (ConcreteExtCall2 ext (m64) ((withSelf (.null) [a67])) ([]) (rt62) (rt69) (call68)) →
    (rt69.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [.none, .none, .none])) ([]) (rt69) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 70) f none rt = .ok (.none) { rt71 with pyRecursionRemaining := (rt71).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt9 rt12 rt15 rt17 rt22 rt27 rt30 rt33 rt35 rt42 rt44 rt51 rt62 rt69 rt71 arg0 m2 g4 a7 arg1 call8 sm10 sself11 sm13 sself14 call16 m19 call21 m24 call26 sm28 sself29 sm31 sself32 call34 m37 a40 call41 call43 m48 call50 m53 g55 a58 a60 call61 m64 a67 call68 call70 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hlg_3 hga_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hgm_15 hcall_2 hp_19 hgm_20 hcall_3 hp_24 hls_25 hls_26 hcall_4 hp_30 hp_31 hgm_32 hga_33 hcall_5 hp_37 hcall_6 hp_41 hp_42 htr_43 hgm_44 hcall_7 hp_48 hgm_49 hlg_50 hga_51 hga_52 hcall_8 hp_56 hgm_57 hga_58 hcall_9 hp_62 hcall_10 hp_66
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  let rt18 := rt17
  let rt23 := rt22
  let rt36 := rt35
  let rt39 := rt36
  let rt46 := rt44
  let rt47 := rt46
  let rt52 := rt51
  let rt56 := rt52
  let rt57 := rt56
  let rt59 := rt57
  let rt63 := rt62
  let rt66 := rt63
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_Lambda_L1057_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt12 rt15 rt17 rt18 rt22 rt23 rt27 rt30 rt33 rt35 rt36 rt39 rt42 rt44 rt46 rt47 rt51 rt52 rt56 rt57 rt59 rt62 rt63 rt66 rt69 rt71 arg0 m2 .null g4 a7 arg1 call8 sm10 sself11 sm13 sself14 call16 m19 .null call21 m24 .null call26 sm28 sself29 sm31 sself32 call34 m37 .null a40 call41 call43 m48 .null call50 m53 .null g55 a58 a60 call61 m64 .null a67 call68 call70
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_25) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_41 hp_42 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_48 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_49) (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_56 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_57) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_58) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_62 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_66

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt14 : Rt) (rt16 : Rt) (rt23 : Rt) (rt25 : Rt) (rt30 : Rt) (rt33 : Rt) (rt36 : Rt) (rt38 : Rt) (rt42 : Rt) (rt47 : Rt) (rt48 : Rt) (rt50 : Rt) (rt54 : Rt) (rt60 : Rt) (k_2 : Val) (k_3 : Val) (k_5 : Val) (k_6 : Val) (arg0 : Val) (dv2 : Val) (m5 : Val) (g7 : Val) (a10 : Val) (arg1 : Val) (a12 : Val) (call13 : Val) (dv15 : Val) (m18 : Val) (a21 : Val) (call22 : Val) (dv24 : Val) (m27 : Val) (call29 : Val) (sm31 : Val) (sself32 : Val) (sm34 : Val) (sself35 : Val) (call37 : Val) (a40 : Val) (dv41 : Val) (m44 : Val) (fn46 : Val) (dv49 : Val) (a52 : Val) (call53 : Val) (a56 : Val) (call59 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_MatchClass_L1126_code k_2 k_3 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv2 rt3) →
    ((dv2 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt3) (dv2) "set_precedence" (m5)) →
    (ConcreteGlobalRead (rt3) f "_Precedence" (g7)) →
    (ConcreteAttrRead2 (rt3) (g7) "ATOM" (a10)) →
    (ConcreteAttrRead2 (rt3) (arg1) "cls" (a12)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [a10, a12])) ([]) (rt3) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt14) = .ok dv15 rt16) →
    ((dv15 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt16) (dv15) "traverse" (m18)) →
    (ConcreteAttrRead2 (rt16) (arg1) "cls" (a21)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [a21])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt23) = .ok dv24 rt25) →
    ((dv24 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt25) (dv24) "delimit" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [.str "(", .str ")"])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call29) (specialName 1) (rt30) (rt33) (some (sm31, sself32))) →
    (ConcreteExtLookupSpecial ext (call29) (specialName 0) (rt33) (rt36) (some (sm34, sself35))) →
    (ConcreteExtCall2 ext (sm34) ((withSelf (sself35) [])) ([]) (rt36) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrRead2 (rt38) (arg1) "patterns" (a40)) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt38) = .ok dv41 rt42) →
    ((dv41 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt42) (dv41) "interleave" (m44)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt42 with heap := (rt42).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn46 rt47) →
    ((setFuncAttrBody 8 (.ref (rt42).heap.size) (fn46) : RM Unit) (rt47) = .ok () rt48) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt48) = .ok dv49 rt50) →
    ((dv49 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt50) (dv49) "traverse" (a52)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [fn46, a52, a40])) ([]) (rt50) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (ConcreteAttrRead2 (rt54) (arg1) "kwd_attrs" (a56)) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt54) (a56) false) →
    (ConcreteExtCall2 ext (sm31) ((withSelf (sself32) [.none, .none, .none])) ([]) (rt54) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 57) f none rt = .ok (.none) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt1 rt3 rt14 rt16 rt23 rt25 rt30 rt33 rt36 rt38 rt42 rt47 rt48 rt50 rt54 rt60 k_2 k_3 k_5 k_6 arg0 dv2 m5 g7 a10 arg1 a12 call13 dv15 m18 a21 call22 dv24 m27 call29 sm31 sself32 sm34 sself35 call37 a40 dv41 m44 fn46 dv49 a52 call53 a56 call59 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hlg_7 hga_8 hga_9 hcall_0 hp_13 hp_14 hp_15 hgm_16 hga_17 hcall_1 hp_21 hp_22 hp_23 hgm_24 hcall_2 hp_28 hls_29 hls_30 hcall_3 hp_34 hga_35 hp_36 hp_37 hp_38 hgm_39 hp_40 hp_41 hp_42 hp_43 hga_44 hcall_4 hp_48 hga_49 hp_50 htr_51 hcall_5 hp_55
  let rt4 := rt3
  let rt8 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt17 := rt16
  let rt20 := rt17
  let rt26 := rt25
  let rt39 := rt38
  let rt43 := rt42
  let rt51 := rt50
  let rt55 := rt54
  let rt58 := rt55
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_MatchClass_L1126_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 rt9 rt11 rt14 rt16 rt17 rt20 rt23 rt25 rt26 rt30 rt33 rt36 rt38 rt39 rt42 rt43 rt47 rt48 rt50 rt51 rt54 rt55 rt58 rt60 k_2 k_3 k_5 k_6 arg0 dv2 m5 .null g7 a10 arg1 a12 call13 dv15 m18 .null a21 call22 dv24 m27 .null call29 sm31 sself32 sm34 sself35 call37 a40 dv41 m44 .null fn46 dv49 a52 call53 a56 call59
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_29) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) hp_36 hp_37 hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) hp_40 hp_41 hp_42 hp_43 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_48 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) hp_50 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_51) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_55

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt11 : Rt) (rt14 : Rt) (rt17 : Rt) (rt19 : Rt) (rt23 : Rt) (rt28 : Rt) (rt29 : Rt) (rt36 : Rt) (rt38 : Rt) (rt42 : Rt) (k_0 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (fn2 : Val) (dv5 : Val) (m8 : Val) (call10 : Val) (sm12 : Val) (sself13 : Val) (sm15 : Val) (sself16 : Val) (call18 : Val) (arg1 : Val) (a21 : Val) (dv22 : Val) (m25 : Val) (fn27 : Val) (g30 : Val) (a33 : Val) (callkw35 : Val) (call37 : Val) (a40 : Val) (call41 : Val) (kw34 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_MatchMapping_L1106_code k_0 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn2 rt3) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn2) : RM Unit) (rt3) = .ok () rt4) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt6) (dv5) "delimit" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "{", .str "}"])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call10) (specialName 1) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtLookupSpecial ext (call10) (specialName 0) (rt14) (rt17) (some (sm15, sself16))) →
    (ConcreteExtCall2 ext (sm15) ((withSelf (sself16) [])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg1) "keys" (a21)) →
    (3 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt19) = .ok dv22 rt23) →
    ((dv22 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt23) (dv22) "interleave" (m25)) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt23 with heap := (rt23).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn27 rt28) →
    ((setFuncAttrBody 8 (.ref (rt23).heap.size) (fn27) : RM Unit) (rt28) = .ok () rt29) →
    (ConcreteGlobalRead (rt29) f "zip" (g30)) →
    (ConcreteAttrRead2 (rt29) (arg1) "patterns" (a33)) →
    (kwNames (k_4) (rt29) = .ok kw34 (rt29)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [a21, a33, .bool true])) (kw34) (rt29) (rt36) (callkw35)) →
    (rt36.pendingExc = .null) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [fn27, fn2, callkw35])) ([]) (rt36) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrRead2 (rt38) (arg1) "rest" (a40)) →
    (4 < f.fast.size) →
    ((a40 : Val) = Val.none) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [.none, .none, .none])) ([]) (rt38) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt1 rt3 rt4 rt6 rt11 rt14 rt17 rt19 rt23 rt28 rt29 rt36 rt38 rt42 k_0 k_3 k_4 arg0 fn2 dv5 m8 call10 sm12 sself13 sm15 sself16 call18 arg1 a21 dv22 m25 fn27 g30 a33 callkw35 call37 a40 call41 kw34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hgm_9 hcall_0 hp_13 hls_14 hls_15 hcall_1 hp_19 hga_20 hp_21 hp_22 hp_23 hgm_24 hp_25 hp_26 hlg_27 hga_28 hp_29 hcall_2 hp_33 hcall_3 hp_37 hga_38 hp_39 hp_40 hcall_4 hp_44
  let rt7 := rt6
  let rt20 := rt19
  let rt24 := rt23
  let rt31 := rt29
  let rt32 := rt31
  let rt39 := rt38
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_MatchMapping_L1106_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt7 rt11 rt14 rt17 rt19 rt20 rt23 rt24 rt28 rt29 rt31 rt32 rt36 rt38 rt39 rt42 k_0 k_3 k_4 arg0 fn2 dv5 m8 .null call10 sm12 sself13 sm15 sself16 call18 arg1 a21 dv22 m25 .null fn27 g30 a33 callkw35 call37 a40 call41 kw34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) hp_29 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_33 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) hp_39 hp_40 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_arguments_L998_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "posonlyargs" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__ast_unparse_py_Unparser_visit_arguments_L998_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__colorize_py_ThemeSection___len___L161_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__dataclass_fields__" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__colorize_py_ThemeSection___len___L161_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__colorize_py_ThemeSection_copy_with_L144_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteAttrErr (rt2) (rt5) (arg0) "__dataclass_fields__" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 rt5 k_1 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgae_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__colorize_py_ThemeSection_copy_with_L144_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt28 : Rt) (rt35 : Rt) (rt42 : Rt) (rt49 : Rt) (rt56 : Rt) (rt63 : Rt) (rt70 : Rt) (rt77 : Rt) (rt84 : Rt) (rt91 : Rt) (rt98 : Rt) (rt101 : Rt) (k_1 : Val) (arg0 : Val) (g1 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (m11 : Val) (call13 : Val) (g15 : Val) (m18 : Val) (call20 : Val) (g22 : Val) (m25 : Val) (call27 : Val) (g29 : Val) (m32 : Val) (call34 : Val) (g36 : Val) (m39 : Val) (call41 : Val) (g43 : Val) (m46 : Val) (call48 : Val) (g50 : Val) (m53 : Val) (call55 : Val) (g57 : Val) (m60 : Val) (call62 : Val) (g64 : Val) (m67 : Val) (call69 : Val) (g71 : Val) (m74 : Val) (call76 : Val) (g78 : Val) (m81 : Val) (call83 : Val) (g85 : Val) (m88 : Val) (call90 : Val) (g92 : Val) (m95 : Val) (call97 : Val) (callkw100 : Val) (kw99 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__colorize_py_Theme_no_colors_L522_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Argparse" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "no_colors" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "Ast" (g8)) →
    (ConcreteMethodRead (rt7) (g8) "no_colors" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "Calendar" (g15)) →
    (ConcreteMethodRead (rt14) (g15) "no_colors" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "Difflib" (g22)) →
    (ConcreteMethodRead (rt21) (g22) "no_colors" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "FancyCompleter" (g29)) →
    (ConcreteMethodRead (rt28) (g29) "no_colors" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt28) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteGlobalRead (rt35) f "HttpServer" (g36)) →
    (ConcreteMethodRead (rt35) (g36) "no_colors" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [])) ([]) (rt35) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteGlobalRead (rt42) f "LiveProfiler" (g43)) →
    (ConcreteMethodRead (rt42) (g43) "no_colors" (m46)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [])) ([]) (rt42) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    (ConcreteGlobalRead (rt49) f "Pickletools" (g50)) →
    (ConcreteMethodRead (rt49) (g50) "no_colors" (m53)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [])) ([]) (rt49) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteGlobalRead (rt56) f "ProfilerDump" (g57)) →
    (ConcreteMethodRead (rt56) (g57) "no_colors" (m60)) →
    (ConcreteExtCall2 ext (m60) ((withSelf (.null) [])) ([]) (rt56) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteGlobalRead (rt63) f "Syntax" (g64)) →
    (ConcreteMethodRead (rt63) (g64) "no_colors" (m67)) →
    (ConcreteExtCall2 ext (m67) ((withSelf (.null) [])) ([]) (rt63) (rt70) (call69)) →
    (rt70.pendingExc = .null) →
    (ConcreteGlobalRead (rt70) f "Timeit" (g71)) →
    (ConcreteMethodRead (rt70) (g71) "no_colors" (m74)) →
    (ConcreteExtCall2 ext (m74) ((withSelf (.null) [])) ([]) (rt70) (rt77) (call76)) →
    (rt77.pendingExc = .null) →
    (ConcreteGlobalRead (rt77) f "Tokenize" (g78)) →
    (ConcreteMethodRead (rt77) (g78) "no_colors" (m81)) →
    (ConcreteExtCall2 ext (m81) ((withSelf (.null) [])) ([]) (rt77) (rt84) (call83)) →
    (rt84.pendingExc = .null) →
    (ConcreteGlobalRead (rt84) f "Traceback" (g85)) →
    (ConcreteMethodRead (rt84) (g85) "no_colors" (m88)) →
    (ConcreteExtCall2 ext (m88) ((withSelf (.null) [])) ([]) (rt84) (rt91) (call90)) →
    (rt91.pendingExc = .null) →
    (ConcreteGlobalRead (rt91) f "Unittest" (g92)) →
    (ConcreteMethodRead (rt91) (g92) "no_colors" (m95)) →
    (ConcreteExtCall2 ext (m95) ((withSelf (.null) [])) ([]) (rt91) (rt98) (call97)) →
    (rt98.pendingExc = .null) →
    (kwNames (k_1) (rt98) = .ok kw99 (rt98)) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [call6, call13, call20, call27, call34, call41, call48, call55, call62, call69, call76, call83, call90, call97])) (kw99) (rt98) (rt101) (callkw100)) →
    (rt101.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (callkw100) { rt101 with pyRecursionRemaining := (rt101).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt7 rt14 rt21 rt28 rt35 rt42 rt49 rt56 rt63 rt70 rt77 rt84 rt91 rt98 rt101 k_1 arg0 g1 m4 call6 g8 m11 call13 g15 m18 call20 g22 m25 call27 g29 m32 call34 g36 m39 call41 g43 m46 call48 g50 m53 call55 g57 m60 call62 g64 m67 call69 g71 m74 call76 g78 m81 call83 g85 m88 call90 g92 m95 call97 callkw100 kw99 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hlg_7 hgm_8 hcall_1 hp_12 hlg_13 hgm_14 hcall_2 hp_18 hlg_19 hgm_20 hcall_3 hp_24 hlg_25 hgm_26 hcall_4 hp_30 hlg_31 hgm_32 hcall_5 hp_36 hlg_37 hgm_38 hcall_6 hp_42 hlg_43 hgm_44 hcall_7 hp_48 hlg_49 hgm_50 hcall_8 hp_54 hlg_55 hgm_56 hcall_9 hp_60 hlg_61 hgm_62 hcall_10 hp_66 hlg_67 hgm_68 hcall_11 hp_72 hlg_73 hgm_74 hcall_12 hp_78 hlg_79 hgm_80 hcall_13 hp_84 hp_85 hcall_14 hp_89
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt23 := rt21
  let rt24 := rt23
  let rt30 := rt28
  let rt31 := rt30
  let rt37 := rt35
  let rt38 := rt37
  let rt44 := rt42
  let rt45 := rt44
  let rt51 := rt49
  let rt52 := rt51
  let rt58 := rt56
  let rt59 := rt58
  let rt65 := rt63
  let rt66 := rt65
  let rt72 := rt70
  let rt73 := rt72
  let rt79 := rt77
  let rt80 := rt79
  let rt86 := rt84
  let rt87 := rt86
  let rt93 := rt91
  let rt94 := rt93
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__colorize_py_Theme_no_colors_L522_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt14 rt16 rt17 rt21 rt23 rt24 rt28 rt30 rt31 rt35 rt37 rt38 rt42 rt44 rt45 rt49 rt51 rt52 rt56 rt58 rt59 rt63 rt65 rt66 rt70 rt72 rt73 rt77 rt79 rt80 rt84 rt86 rt87 rt91 rt93 rt94 rt98 rt101 k_1 arg0 g1 m4 .null call6 g8 m11 .null call13 g15 m18 .null call20 g22 m25 .null call27 g29 m32 .null call34 g36 m39 .null call41 g43 m46 .null call48 g50 m53 .null call55 g57 m60 .null call62 g64 m67 .null call69 g71 m74 .null call76 g78 m81 .null call83 g85 m88 .null call90 g92 m95 .null call97 callkw100 kw99
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_42 (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_48 (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_54 (concrete_loadGlobal_of_read _ _ _ _ hlg_55) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_56) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_60 (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_62) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_66 (concrete_loadGlobal_of_read _ _ _ _ hlg_67) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_68) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_72 (concrete_loadGlobal_of_read _ _ _ _ hlg_73) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_74) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_78 (concrete_loadGlobal_of_read _ _ _ _ hlg_79) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_80) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_84 hp_85 (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_89

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_attlist_L260_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "rawdata" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_attlist_L260_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_element_L249_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_scan_name" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_element_L249_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (sl5 : Val) (res9 : Val) (res11 : Val) (sl13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_entity_L340_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 1) (res3)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "%") (.bool true)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (arg1) (Val.int 1) (res9)) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (res9) (Val.int 1) (res11)) →
    (ConcreteGetItem ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res9) (res11) .none) }) (a2) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.size) (sl13)) →
    (5 < f.fast.size) →
    (ConcreteTruthy ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res9) (res11) .none) }) (sl13) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 29) f none rt = .ok (.int (-1)) { { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res9) (res11) .none) } with pyRecursionRemaining := ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res9) (res11) .none) }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt arg0 a2 arg1 res3 sl5 res9 res11 sl13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hbo_4 hgi_5 hcm_6 hbo_7 hp_8 hbo_9 hgi_10 hp_11 htr_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (arg1) (res3) .none) }
  let rt7 := rt6
  let rt10 := rt7
  let rt12 := rt10
  let rt14 := { rt12 with heap := (rt12).heap.push (.slice (res9) (res11) .none) }
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_entity_L340_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 rt7 rt10 rt12 rt14 rt16 arg0 a2 arg1 res3 sl5 res9 res11 sl13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_10) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_12)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_notation_L317_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_scan_name" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_notation_L317_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_4 : Val) (k_13 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_subset_L179_code k_4 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteCompare 18 (arg1) (call5) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.int (-1)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt6 k_4 k_13 arg0 a2 g3 call5 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hp_10 hcm_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__parse_doctype_subset_L179_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 k_4 k_13 arg0 a2 g3 call5 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__scan_name_L376_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (arg1) (call5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (k_2) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt6 k_2 arg0 a2 g3 call5 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase__scan_name_L376_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 k_2 arg0 a2 g3 call5 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (sl5 : Val) (g9 : Val) (m12 : Val) (res14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_parse_comment_L165_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rawdata" (a2)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 4) (res3)) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 119 (sl5) (.str "<!--") (.bool false)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) f "_commentclose" (g9)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (g9) "search" (m12)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (arg1) (Val.int 4) (res14)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a2, res14])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt17) (call16) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.int (-1)) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt17 arg0 a2 arg1 res3 sl5 g9 m12 res14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hbo_4 hgi_5 hcm_6 hlg_7 hgm_8 hbo_9 hcall_0 hp_13 hp_14 htr_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (arg1) (res3) .none) }
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt15 := rt11
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_parse_comment_L165_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt11 rt15 rt17 rt19 arg0 a2 arg1 res3 sl5 g9 m12 .null res14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_12 : Val) (k_13 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (sl5 : Val) (res9 : Val) (sl11 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_parse_declaration_L60_code k_12 k_13)) →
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
    (3 < f.fast.size) →
    (ConcreteGetItem ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (sl5)) →
    (ConcreteCompare 88 (sl5) (.str "<!") (.bool true)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }) 0 (res3) (Val.int 1) (res9)) →
    (ConcreteGetItem ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res3) (res9) .none) }) (a2) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.size) (sl11)) →
    (ConcreteCompare 88 (sl11) (.str ">") (.bool true)) →
    (ConcreteBinOp2 ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res3) (res9) .none) }) 0 (res3) (Val.int 1) (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 27) f none rt = .ok (res15) { { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res3) (res9) .none) } with pyRecursionRemaining := ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.slice (arg1) (res3) .none) }).heap.push (.slice (res3) (res9) .none) }).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P f rt k_12 k_13 arg0 a2 arg1 res3 sl5 res9 sl11 res15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hbo_4 hp_5 hgi_6 hcm_7 hbo_8 hgi_9 hcm_10 hbo_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := { rt4 with heap := (rt4).heap.push (.slice (arg1) (res3) .none) }
  let rt7 := rt6
  let rt10 := rt7
  let rt12 := { rt10 with heap := (rt10).heap.push (.slice (res3) (res9) .none) }
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_parse_declaration_L60_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 rt7 rt10 rt12 rt13 rt16 k_12 k_13 arg0 a2 arg1 res3 sl5 res9 sl11 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_getItem_of_get P HostExt2.empty ctx _ _ _ _ hgi_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_11)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (k_5 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_parse_marked_section_L141_code k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "rawdata" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 k_4 k_5 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_parse_marked_section_L141_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 k_5 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_updatepos_L44_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 188 (arg1) (arg2) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (arg2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P f rt arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__markupbase_py_ParserBase_updatepos_L44_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__py_abc_py_ABCMeta___new___L35_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (9 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__py_abc_py_ABCMeta___new___L35_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (fmt7 : Val) (a10 : Val) (fmt11 : Val) (fmt13 : Val) (a16 : Val) (fmt17 : Val) (a20 : Val) (a22 : Val) (a26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22a.w22a_Lib__py_warnings_py__formatwarnmsg_impl_L153_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "category" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "filename" (a6)) →
    (∀ sv, (a6 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a6) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (fmt7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "lineno" (a10)) →
    (∀ sv, (a10 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a10) (.null) (rt8) (rt12) (fmt11)) →
    (∀ sv, (a4 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a4) (.null) (rt12) (rt14) (fmt13)) →
    (ConcreteAttrRead2 (rt14) (arg0) "message" (a16)) →
    (∀ sv, (a16 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a16) (.null) (rt14) (rt18) (fmt17)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt18) (arg0) "line" (a20)) →
    ((a20 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt18) (arg0) "line" (a22)) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt18) (a22) false) →
    (ConcreteAttrRead2 (rt18) (arg0) "source" (a26)) →
    ((a26 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.str (String.join (([fmt7, Val.str ":", fmt11, Val.str ": ", fmt13, Val.str ": ", fmt17, Val.str "\n"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt8 rt12 rt14 rt18 arg0 a2 a4 a6 fmt7 a10 fmt11 fmt13 a16 fmt17 a20 a22 a26 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 hp_5 hfm_6 hga_7 hp_8 hfm_9 hp_10 hfm_11 hga_12 hp_13 hfm_14 hp_15 hga_16 hp_17 hga_18 hp_19 htr_20 hga_21 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt8
  let rt15 := rt14
  let rt19 := rt18
  let rt21 := rt19
  let rt24 := rt21
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave22a.w22a_Lib__py_warnings_py__formatwarnmsg_impl_L153_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt9 rt12 rt14 rt15 rt18 rt19 rt21 rt24 rt25 arg0 a2 a4 a6 fmt7 a10 fmt11 fmt13 a16 fmt17 a20 a22 a26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_9) hp_10 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_14) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard157_bridge_count : Nat := 75
def shard157_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard157_bridge_thm : shard157_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-157"
    pyFile := "Lib/email/feedparser.py"
    pyFns := ["libBridgesExt_shard_157"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (42 ok, 33 err; 43 pure, 32 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt157.lean"
    status := .proven
    prop := ``shard157_bridge_spec
    thm := some ``shard157_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt157
