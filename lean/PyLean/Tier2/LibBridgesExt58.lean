import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave9c
import PyLean.Bytecode.Wave9d
import PyLean.Bytecode.Wave9e
import PyLean.Bytecode.Wave9f
import PyLean.Bytecode.Wave9g

/-!
PyLean.Tier2.LibBridgesExt58 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 58, 70 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt58

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (a10 : Val) (call11 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Assert_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "assert "])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "traverse" (m7)) →
    (ConcreteAttrRead (rt5) (arg1) "test" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead (rt12) (arg1) "msg" (a14)) →
    (ConcreteTruthy (rt12) (a14) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 m7 arg1 a10 call11 a14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hga_8 hcall_1 hp_12 hga_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Assert_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 rt12 rt13 rt16 arg0 m2 .null call4 m7 .null arg1 a10 call11 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_AsyncFor_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_for_helper" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "async for ", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_AsyncFor_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_AsyncFunctionDef_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_function_helper" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "async def"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_AsyncFunctionDef_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Break_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "break"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Break_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Continue_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "continue"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Continue_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_For_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_for_helper" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "for ", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_For_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_FunctionDef_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_function_helper" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "def"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_FunctionDef_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Interpolation_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_interpolation" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "str" (a5)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .bool (((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) (.none) then 1 else 0) ^^^ 1) != 0)])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt8 k_1 arg0 m2 arg1 a5 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hp_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Interpolation_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt8 k_1 arg0 m2 .null arg1 a5 callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_JoinedStr_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_ftstring" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "values" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [a5, .str "f"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 a5 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_JoinedStr_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 arg0 m2 .null arg1 a5 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (res6 : Val) (call8 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_ParamSpec_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((.str "**")) ((a5)) (res6)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [res6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead (rt9) (arg1) "default_value" (a11)) →
    (ConcreteTruthy (rt9) (a11) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt9 arg0 m2 arg1 a5 res6 call8 a11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hbo_4 hcall_0 hp_8 hga_9 htr_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt4
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_ParamSpec_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt9 rt10 rt13 arg0 m2 .null arg1 a5 res6 call8 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Pass_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "pass"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Pass_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (a7 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Raise_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "raise"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (arg1) "exc" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (ConcreteAttrRead (rt5) (arg1) "cause" (a11)) →
    (ConcreteTruthy (rt5) (a11) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt5 arg0 m2 call4 arg1 a7 a11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 htr_8 hga_9 htr_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Raise_wp.2.2.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 rt10 rt13 arg0 m2 .null call4 arg1 a7 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Return_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "return"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (arg1) "value" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt5 arg0 m2 call4 arg1 a7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 htr_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_Return_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 arg0 m2 .null call4 arg1 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TemplateStr_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_ftstring" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "values" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [a5, .str "t"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 a5 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TemplateStr_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 arg0 m2 .null arg1 a5 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt19 : Rt) (rt24 : Rt) (rt31 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (a10 : Val) (call11 : Val) (m14 : Val) (a17 : Val) (call18 : Val) (m21 : Val) (call23 : Val) (m26 : Val) (a29 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TypeAlias_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fill" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "type "])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "traverse" (m7)) →
    (ConcreteAttrRead (rt5) (arg1) "name" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (arg0) "_type_params_helper" (m14)) →
    (ConcreteAttrRead (rt12) (arg1) "type_params" (a17)) →
    (ConcreteExtCall ext (m14) ((withSelf (.null) [a17])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (arg0) "write" (m21)) →
    (ConcreteExtCall ext (m21) ((withSelf (.null) [.str " = "])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteMethodRead (rt24) (arg0) "traverse" (m26)) →
    (ConcreteAttrRead (rt24) (arg1) "value" (a29)) →
    (ConcreteExtCall ext (m26) ((withSelf (.null) [a29])) ([]) (rt24) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 32) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt5 rt12 rt19 rt24 rt31 arg0 m2 call4 m7 arg1 a10 call11 m14 a17 call18 m21 call23 m26 a29 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hga_8 hcall_1 hp_12 hgm_13 hga_14 hcall_2 hp_18 hgm_19 hcall_3 hp_23 hgm_24 hga_25 hcall_4 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt13 := rt12
  let rt16 := rt13
  let rt20 := rt19
  let rt25 := rt24
  let rt28 := rt25
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TypeAlias_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 rt12 rt13 rt16 rt19 rt20 rt24 rt25 rt28 rt31 arg0 m2 .null call4 m7 .null arg1 a10 call11 m14 .null a17 call18 m21 .null call23 m26 .null a29 call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_23 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_29

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (res6 : Val) (call8 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TypeVarTuple_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 ((.str "*")) ((a5)) (res6)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [res6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead (rt9) (arg1) "default_value" (a11)) →
    (ConcreteTruthy (rt9) (a11) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt9 arg0 m2 arg1 a5 res6 call8 a11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hbo_4 hcall_0 hp_8 hga_9 htr_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt4
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TypeVarTuple_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt9 rt10 rt13 arg0 m2 .null arg1 a5 res6 call8 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (call6 : Val) (a9 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TypeVar_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [a5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg1) "bound" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    (ConcreteAttrRead (rt7) (arg1) "default_value" (a13)) →
    (ConcreteTruthy (rt7) (a13) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 a5 call6 a9 a13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hcall_0 hp_7 hga_8 htr_9 hga_10 htr_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave9c.w9c_Lib__ast_unparse_py_Unparser_visit_TypeVar_wp.2.2.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt8 rt11 rt12 rt15 arg0 m2 .null arg1 a5 call6 a9 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_11)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_Ellipsis_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "..."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_Ellipsis_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (a2 : Val) (a4 : Val) (arg0 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_MatchAs_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "pattern" (a4)) →
    (3 < f.fast.size) →
    (a2 = .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str "_"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt9 arg1 a2 a4 arg0 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hp_5 hp_6 hgm_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_MatchAs_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt9 arg1 a2 a4 arg0 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (a11 : Val) (a15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_Slice_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "lower" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str ":"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead (rt9) (arg1) "upper" (a11)) →
    (ConcreteTruthy (rt9) (a11) false) →
    (ConcreteAttrRead (rt9) (arg1) "step" (a15)) →
    (ConcreteTruthy (rt9) (a15) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt9 arg1 a2 arg0 m6 call8 a11 a15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hgm_4 hcall_0 hp_8 hga_9 htr_10 hga_11 htr_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt9
  let rt13 := rt10
  let rt14 := rt13
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_Slice_wp.2.2.2.2.2.2.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt9 rt10 rt13 rt14 rt17 arg1 a2 arg0 m6 .null call8 a11 a15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (rt23 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (g9 : Val) (a12 : Val) (arg1 : Val) (a14 : Val) (call15 : Val) (m18 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_Starred_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "*"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "set_precedence" (m7)) →
    (ConcreteGlobalRead (rt5) f "_Precedence" (g9)) →
    (ConcreteAttrRead (rt5) (g9) "EXPR" (a12)) →
    (ConcreteAttrRead (rt5) (arg1) "value" (a14)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a12, a14])) ([]) (rt5) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteMethodRead (rt16) (arg0) "traverse" (m18)) →
    (ConcreteAttrRead (rt16) (arg1) "value" (a21)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [a21])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt5 rt16 rt23 arg0 m2 call4 m7 g9 a12 arg1 a14 call15 m18 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hlg_8 hga_9 hga_10 hcall_1 hp_14 hgm_15 hga_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt10 := rt6
  let rt11 := rt10
  let rt13 := rt11
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_Starred_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt11 rt13 rt16 rt17 rt20 rt23 arg0 m2 .null call4 m7 .null g9 a12 arg1 a14 call15 m18 .null a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_alias_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [a5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg1) "asname" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 a5 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hcall_0 hp_7 hga_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_alias_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt8 rt11 arg0 m2 .null arg1 a5 call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_arg_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "arg" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [a5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg1) "annotation" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 a5 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hcall_0 hp_7 hga_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_arg_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt8 rt11 arg0 m2 .null arg1 a5 call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (a12 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_keyword_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "arg" (a2)) →
    (a2 = .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [.str "**"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "traverse" (m9)) →
    (ConcreteAttrRead (rt7) (arg1) "value" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt7 rt14 arg1 a2 arg0 m4 call6 m9 a12 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hgm_4 hcall_0 hp_8 hgm_9 hga_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_keyword_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt8 rt11 rt14 arg1 a2 arg0 m4 .null call6 m9 .null a12 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (call6 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_withitem_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "traverse" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "context_expr" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [a5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg1) "optional_vars" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 a5 call6 a9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hcall_0 hp_7 hga_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__ast_unparse_py_Unparser_visit_withitem_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 rt8 rt11 arg0 m2 .null arg1 a5 call6 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__colorize_py_set_theme_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Theme" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    ((dictSetStr f.globals "_theme" (arg0) : RM Unit) (rt6) = .ok () rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt6 rt9 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__colorize_py_set_theme_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) hp_8

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g8 : Val) (call10 : Val) (g12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9d.w9d_Lib__pydecimal_py_Decimal___float___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_isnan" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (ConcreteGlobalRead (rt5) f "str" (g8)) →
    (ConcreteExtCall ext (g8) ((withSelf (.null) [arg0])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "float" (g12)) →
    (ConcreteExtCall ext (g12) ((withSelf (.null) [call10])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 rt11 rt15 arg0 m2 call4 g8 call10 g12 call14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6 hlg_7 hcall_1 hp_11 hp_12 hlg_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave9d.w9d_Lib__pydecimal_py_Decimal___float___wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 arg0 m2 .null call4 g8 call10 g12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (arg1 : Val) (callkw4 : Val) (m7 : Val) (arg0 : Val) (callkw10 : Val) (kw3 : List String) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_exp_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_convert_other" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .bool true])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (callkw4) "exp" (m7)) →
    (kwNames (k_2) (rt5) = .ok kw9 (rt5)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg0])) (kw9) (rt5) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt5 rt11 k_1 k_2 g1 arg1 callkw4 m7 arg0 callkw10 kw3 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hcall_0 hp_7 hp_8 hgm_9 hp_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_exp_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt11 k_1 k_2 g1 arg1 callkw4 m7 .null arg0 callkw10 kw3 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (arg1 : Val) (callkw4 : Val) (m7 : Val) (arg0 : Val) (callkw10 : Val) (kw3 : List String) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_ln_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_convert_other" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .bool true])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (callkw4) "ln" (m7)) →
    (kwNames (k_2) (rt5) = .ok kw9 (rt5)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg0])) (kw9) (rt5) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt5 rt11 k_1 k_2 g1 arg1 callkw4 m7 arg0 callkw10 kw3 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hcall_0 hp_7 hp_8 hgm_9 hp_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_ln_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt11 k_1 k_2 g1 arg1 callkw4 m7 .null arg0 callkw10 kw3 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (arg1 : Val) (callkw4 : Val) (m7 : Val) (arg0 : Val) (callkw10 : Val) (kw3 : List String) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_log10_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_convert_other" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .bool true])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (callkw4) "log10" (m7)) →
    (kwNames (k_2) (rt5) = .ok kw9 (rt5)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg0])) (kw9) (rt5) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt5 rt11 k_1 k_2 g1 arg1 callkw4 m7 arg0 callkw10 kw3 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hcall_0 hp_7 hp_8 hgm_9 hp_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_log10_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt11 k_1 k_2 g1 arg1 callkw4 m7 .null arg0 callkw10 kw3 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (arg1 : Val) (callkw4 : Val) (m7 : Val) (arg0 : Val) (callkw10 : Val) (kw3 : List String) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_sqrt_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_convert_other" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .bool true])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (callkw4) "sqrt" (m7)) →
    (kwNames (k_2) (rt5) = .ok kw9 (rt5)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg0])) (kw9) (rt5) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt5 rt11 k_1 k_2 g1 arg1 callkw4 m7 arg0 callkw10 kw3 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hcall_0 hp_7 hp_8 hgm_9 hp_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Context_sqrt_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt11 k_1 k_2 g1 arg1 callkw4 m7 .null arg0 callkw10 kw3 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Decimal___copy___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "Decimal" (g5)) →
    (((((if pyIs (rt4) (call3) (g5) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Decimal___copy___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg0 call3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Decimal___deepcopy___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "Decimal" (g5)) →
    (((((if pyIs (rt4) (call3) (g5) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Decimal___deepcopy___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg0 call3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Decimal__isinteger_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_is_special" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pydecimal_py_Decimal__isinteger_wp.2) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9e.w9e_Lib__pyio_py_text_encoding_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 6) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave9e.w9e_Lib__pyio_py_text_encoding_wp.2.1) P (concreteOM P) f rt arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_detach_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "detach"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_detach_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_read1_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "read1"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_read1_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_read_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "read"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_read_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (callkw5 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_readinto1_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_readinto" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .bool true])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (callkw5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 k_1 arg0 m2 arg1 callkw5 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_readinto1_wp.2) P (concreteOMExt P ext) f rt rt1 rt6 k_1 arg0 m2 .null arg1 callkw5 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "write"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedIOBase_write_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (rt15 : Rt) (rt23 : Rt) (g1 : Val) (g3 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g10 : Val) (a13 : Val) (call14 : Val) (res16 : Val) (a19 : Val) (res20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedReader_tell_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "max" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_BufferedIOMixin" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "tell" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "len" (g10)) →
    (ConcreteAttrRead (rt9) (arg0) "_read_buf" (a13)) →
    (ConcreteExtCall ext (g10) ((withSelf (.null) [a13])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteBinOp (rt15) 10 ((call8)) ((call14)) (res16)) →
    (ConcreteAttrRead (rt15) (arg0) "_read_pos" (a19)) →
    (ConcreteBinOp (rt15) 0 ((res16)) ((a19)) (res20)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res20, Val.int 0])) ([]) (rt15) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt9 rt15 rt23 g1 g3 m6 arg0 call8 g10 a13 call14 res16 a19 res20 call22 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hgm_3 hcall_0 hp_7 hlg_8 hga_9 hcall_1 hp_13 hbo_14 hga_15 hbo_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt11 := rt9
  let rt12 := rt11
  let rt17 := rt15
  let rt18 := rt17
  let rt21 := rt18
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedReader_tell_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 rt11 rt12 rt15 rt17 rt18 rt21 rt23 g1 g3 m6 .null arg0 call8 g10 a13 call14 res16 a19 res20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedWriter__flush_unlocked_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_buf" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedWriter__flush_unlocked_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 rt5 rt8 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (call12 : Val) (res14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedWriter_tell_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_BufferedIOMixin" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "tell" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "len" (g8)) →
    (ConcreteAttrRead (rt7) (arg0) "_write_buf" (a11)) →
    (ConcreteExtCall ext (g8) ((withSelf (.null) [a11])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteBinOp (rt13) 0 ((call6)) ((call12)) (res14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (res14) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt7 rt13 g1 m4 arg0 call6 g8 a11 call12 res14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hlg_7 hga_8 hcall_1 hp_12 hbo_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_BufferedWriter_tell_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt9 rt10 rt13 rt15 g1 m4 .null arg0 call6 g8 a11 call12 res14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_IOBase_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_IOBase__closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_IOBase_close_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_RawIOBase_readinto_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "readinto"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_RawIOBase_readinto_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_RawIOBase_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "write"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py_RawIOBase_write_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin__dealloc_warn_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "raw" (a4)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, .str "_dealloc_warn", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt6) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 htr_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin__dealloc_warn_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "raw" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin_close_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin_flush_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "raw" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "flush" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt11 arg0 a2 a6 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin_flush_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt11 arg0 a2 a6 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (rt22 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (arg1 : Val) (a17 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin_truncate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_checkClosed" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_checkWritable" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "flush" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (arg1 ≠ .none) →
    (ConcreteAttrRead (rt15) (arg0) "raw" (a17)) →
    (ConcreteMethodRead (rt15) (a17) "truncate" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [arg1])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt5 rt10 rt15 rt22 arg0 m2 call4 m7 call9 m12 call14 arg1 a17 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hgm_12 hcall_2 hp_16 hp_17 hga_18 hgm_19 hcall_3 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt16 := rt15
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave9f.w9f_Lib__pyio_py__BufferedIOMixin_truncate_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt16 rt18 rt22 arg0 m2 .null call4 m7 .null call9 m12 .null call14 arg1 a17 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_16 hp_17 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_23

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRWPair_read_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reader" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "read" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt7 arg1 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRWPair_read_wp.2.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg1 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_read_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "flush" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "BufferedReader" (g6)) →
    (ConcreteMethodRead (rt5) (g6) "read" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [arg0, arg1])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt5 rt12 arg1 arg0 m2 call4 g6 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hlg_8 hgm_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_read_wp.2.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt12 arg1 arg0 m2 .null call4 g6 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_tell_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_buf" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BufferedWriter" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "tell" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt11 arg0 a2 g5 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_tell_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt7 rt11 arg0 a2 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg1 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_truncate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BufferedWriter" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "truncate" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt7 arg1 g1 m4 arg0 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hgm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_truncate_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 arg1 g1 m4 .null arg0 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (m8 : Val) (arg1 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_read_buf" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BufferedWriter" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "write" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt11 arg0 a2 g5 m8 arg1 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hlg_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_BufferedRandom_write_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt7 rt11 arg0 a2 g5 m8 .null arg1 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO__blksize_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stat_atopen" (a2)) →
    (a2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEFAULT_BUFFER_SIZE" (g3)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (g3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P f rt arg0 a2 g3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO__blksize_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO__isatty_open_only_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stat_atopen" (a2)) →
    (a2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "isatty" (a6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fd" (a8)) →
    (ConcreteExtCall ext (a6) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt10 arg0 a2 g3 a6 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hga_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO__isatty_open_only_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt10 arg0 a2 g3 a6 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_mode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_created" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_readable" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 14) f none rt = .ok (.str "xb+") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_mode_wp.2.1) P (concreteOM P) f rt rt1 rt4 rt5 rt8 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (arg1 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_read_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_checkClosed" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_checkReadable" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (arg1 = .none) →
    (ConcreteMethodRead (rt10) (arg0) "readall" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt5 rt10 rt15 arg0 m2 call4 m7 call9 arg1 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_read_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 arg0 m2 .null call4 m7 .null call9 arg1 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt21 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m10 : Val) (call12 : Val) (g14 : Val) (a17 : Val) (a19 : Val) (arg2 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_seek_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteMethodRead (rt6) (arg0) "_checkClosed" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteGlobalRead (rt13) f "os" (g14)) →
    (ConcreteAttrRead (rt13) (g14) "lseek" (a17)) →
    (ConcreteAttrRead (rt13) (arg0) "_fd" (a19)) →
    (ConcreteExtCall ext (a17) ((withSelf (.null) [a19, arg1, arg2])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt6 rt13 rt21 g1 arg1 g3 call5 arg0 m10 call12 g14 a17 a19 arg2 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 hlg_15 hga_16 hga_17 hcall_2 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_seek_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt16 rt18 rt21 g1 arg1 g3 call5 arg0 m10 .null call12 g14 a17 a19 arg2 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_21

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_seekable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_checkClosed" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (arg0) "_seekable" (a7)) →
    (a7 ≠ .none) →
    (ConcreteAttrRead (rt5) (arg0) "_seekable" (a9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (a9) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt5 arg0 m2 call4 a7 a9 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hp_7 hga_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_seekable_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt8 arg0 m2 .null call4 a7 a9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (a11 : Val) (g12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_tell_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_checkClosed" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "os" (g6)) →
    (ConcreteAttrRead (rt5) (g6) "lseek" (a9)) →
    (ConcreteAttrRead (rt5) (arg0) "_fd" (a11)) →
    (ConcreteGlobalRead (rt5) f "SEEK_CUR" (g12)) →
    (ConcreteExtCall ext (a9) ((withSelf (.null) [a11, Val.int 0, g12])) ([]) (rt5) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 rt15 arg0 m2 call4 g6 a9 a11 g12 call14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hlg_6 hga_7 hga_8 hlg_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt10 := rt8
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_FileIO_tell_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt10 rt13 rt15 arg0 m2 .null call4 g6 a9 a11 g12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "seennl" (a2)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((k_1)) ((a2)) (res3)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (res3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P f rt k_1 arg0 a2 res3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_wp.2) P (concreteOM P) f rt rt1 rt4 k_1 arg0 a2 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_2)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_detach_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "detach"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_detach_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_read_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "read"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_read_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_readline_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "readline"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_readline_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_truncate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "truncate"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_truncate_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_unsupported" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "write"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOBase_write_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOWrapper_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOWrapper_close_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (a7 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOWrapper_truncate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "flush" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (arg1 ≠ .none) →
    (ConcreteAttrRead (rt5) (arg0) "buffer" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "truncate" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [arg1])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 arg1 a7 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hgm_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave9g.w9g_Lib__pyio_py_TextIOWrapper_truncate_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt8 rt12 arg0 m2 .null call4 arg1 a7 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec)))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, b_69_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard58_bridge_count : Nat := 70
def shard58_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard58_bridge_thm : shard58_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-58"
    pyFile := "Lib/_ast_unparse.py"
    pyFns := ["libBridgesExt_shard_58"]
    statement := "Concrete ObjModel bridges for 70 real Lib functions (9 pure concreteOM, 61 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt58.lean"
    status := .proven
    prop := ``shard58_bridge_spec
    thm := some ``shard58_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt58
