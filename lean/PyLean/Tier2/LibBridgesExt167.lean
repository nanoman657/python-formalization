import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22at
import PyLean.Bytecode.Wave22au
import PyLean.Bytecode.Wave22av
import PyLean.Bytecode.Wave22aw

/-!
PyLean.Tier2.LibBridgesExt167 — Auto-generated ConcreteBridgeExt2 Shards (Shard 167, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt167

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (mod1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pkgutil_py_read_code_L27_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "marshal" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt2) (arg0) "read" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [Val.int 4])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "importlib" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "util" (a11)) →
    (ConcreteAttrRead2 (rt7) (a11) "MAGIC_NUMBER" (a13)) →
    (ConcreteCompare 119 (call6) (a13) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt2 rt7 mod1 arg0 m4 call6 g8 a11 a13 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hga_11 hcm_12
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pkgutil_py_read_code_L27_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt12 rt14 mod1 arg0 m4 .null call6 g8 a11 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pkgutil_py_resolve_name_L407_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 htre_2
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pkgutil_py_resolve_name_L407_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_2)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__Processor_get_OpenVMS_L834_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "vms_lib" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "ImportError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt2 rt5 rt7 ev1 g3 h0 hc hip hst hown hrec hexc hime_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__Processor_get_OpenVMS_L834_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr)) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py___getattr___L1436_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "__version__") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "__version__", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "1.1.0") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py___getattr___L1436_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt16 : Rt) (k_4 : Val) (ev1 : Val) (g3 : Val) (g8 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__get_machine_win32_L792_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_wmi_query" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "OSError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) f "os" (g8)) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (g8) "environ" (a11)) →
    (ConcreteMethodRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (a11) "get" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.str "PROCESSOR_ARCHITEW6432", .str ""])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt2 rt5 rt7 rt16 k_4 ev1 g3 g8 a11 m13 call15 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3 hlg_4 hga_5 hgm_6 hcall_0 hp_10 htr_11
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__get_machine_win32_L792_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt16 rt18 k_4 ev1 g3 g8 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (rt22 : Rt) (rt27 : Rt) (rt33 : Rt) (rt38 : Rt) (k_2 : Val) (m2 : Val) (fn4 : Val) (g6 : Val) (g8 : Val) (arg0 : Val) (call10 : Val) (call12 : Val) (call14 : Val) (m17 : Val) (g19 : Val) (call21 : Val) (m24 : Val) (call26 : Val) (g28 : Val) (a31 : Val) (call32 : Val) (m35 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__platform_L626_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "-") "join" (m2)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn4 rt5) →
    (ConcreteGlobalRead (rt5) f "filter" (g6)) →
    (ConcreteGlobalRead (rt5) f "len" (g8)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [g8, arg0])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn4) ((withSelf (call10) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt15) (call14) "translate" (m17)) →
    (ConcreteGlobalRead (rt15) f "_SIMPLE_SUBSTITUTIONS" (g19)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [g19])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt22) (call21) "replace" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "unknown", .str ""])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "re" (g28)) →
    (ConcreteAttrRead2 (rt27) (g28) "sub" (a31)) →
    (ConcreteExtCall2 ext (a31) ((withSelf (.null) [.str "-{2,}", .str "-", call26])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteMethodRead (rt33) (call32) "rstrip" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [.str "-"])) ([]) (rt33) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (call37) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt5 rt11 rt13 rt15 rt22 rt27 rt33 rt38 k_2 m2 fn4 g6 g8 arg0 call10 call12 call14 m17 g19 call21 m24 call26 g28 a31 call32 m35 call37 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 hcall_1 hp_12 hcall_2 hp_16 hp_17 hgm_18 hlg_19 hcall_3 hp_23 hp_24 hgm_25 hcall_4 hp_29 hp_30 hlg_31 hga_32 hcall_5 hp_36 hgm_37 hcall_6 hp_41
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt16 := rt15
  let rt20 := rt16
  let rt23 := rt22
  let rt29 := rt27
  let rt30 := rt29
  let rt34 := rt33
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__platform_L626_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt20 rt22 rt23 rt27 rt29 rt30 rt33 rt34 rt38 k_2 m2 .null fn4 g6 g8 arg0 call10 call12 call14 m17 .null g19 call21 m24 .null call26 g28 a31 call32 m35 .null call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_36 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_41

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__unknown_as_blank_L870_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "unknown") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__unknown_as_blank_L870_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_9 : Val) (k_11 : Val) (k_13 : Val) (k_15 : Val) (k_17 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__win32_ver_L402_code k_9 k_11 k_13 k_15 k_17)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_wmi_query" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "OSError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 rt5 rt7 k_9 k_11 k_13 k_15 k_17 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__win32_ver_L402_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_9 k_11 k_13 k_15 k_17 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_8 : Val) (k_9 : Val) (arg5 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__wmi_query_L335_code k_8 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) } = rt1) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "_wmi" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt1 rt3 k_8 k_9 arg5 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py__wmi_query_L335_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_8 k_9 arg5 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt12 : Rt) (k_1 : Val) (k_4 : Val) (arg9 : Val) (arg10 : Val) (g3 : Val) (a6 : Val) (g9 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_android_ver_L542_code k_1 k_4)) →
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
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg9)) } = rt1) →
    (9 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg10)) } = rt2) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "sys" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "platform" (a6)) →
    (ConcreteCompare 88 (a6) (.str "android") (.bool false)) →
    (ConcreteGlobalRead (rt2) f "AndroidVer" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4, arg5])) ([]) (rt2) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt1 rt2 rt12 k_1 k_4 arg9 arg10 g3 a6 g9 arg0 arg1 arg2 arg3 arg4 arg5 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hlg_12 hga_13 hcm_14 hlg_15 hcall_0 hp_19
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_android_ver_L542_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt7 rt10 rt12 k_1 k_4 arg9 arg10 g3 a6 g9 arg0 arg1 arg2 arg3 arg4 arg5 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_architecture_L714_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) false) →
    (5 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") true) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") (.str "executable") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") (.str "shared object") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 24) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 htr_4 hp_5 htr_6 hct_7 hct_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_architecture_L714_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt10 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (a4 : Val) (g7 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_ios_ver_L523_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "platform" (a4)) →
    (ConcreteCompare 88 (a4) (.str "ios") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IOSVersionInfo" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt10 g1 a4 g7 arg0 arg1 arg2 arg3 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcm_6 hlg_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_ios_ver_L523_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 g1 a4 g7 arg0 arg1 arg2 arg3 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt21 : Rt) (rt23 : Rt) (k_3 : Val) (k_5 : Val) (k_16 : Val) (arg0 : Val) (g3 : Val) (a6 : Val) (m10 : Val) (fn12 : Val) (g14 : Val) (a17 : Val) (a19 : Val) (call20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_libc_ver_L158_code k_3 k_5 k_16)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "platform" (a6)) →
    (ConcreteCompare 88 (a6) (.str "emscripten") (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str ".") "join" (m10)) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn12 rt13) →
    (ConcreteGlobalRead (rt13) f "sys" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "_emscripten_info" (a17)) →
    (ConcreteAttrRead2 (rt13) (a17) "emscripten_version" (a19)) →
    (ConcreteExtCall2 ext (fn12) ((withSelf (a19) [])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [call20])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.ref (rt23).heap.size) { { rt23 with heap := (rt23).heap.push (.tuple ([.str "emscripten", call22] : List Val).toArray) } with pyRecursionRemaining := ({ rt23 with heap := (rt23).heap.push (.tuple ([.str "emscripten", call22] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt13 rt21 rt23 k_3 k_5 k_16 arg0 g3 a6 m10 fn12 g14 a17 a19 call20 call22 h0 hc hip hst hown hrec hexc hp_0 htr_1 hlg_2 hga_3 hcm_4 hgm_5 hp_6 hlg_7 hga_8 hga_9 hcall_0 hp_13 hcall_1 hp_17 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_libc_ver_L158_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt13 rt15 rt16 rt18 rt21 rt23 k_3 k_5 k_16 arg0 g3 a6 m10 .null fn12 g14 a17 a19 call20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_7 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_system_alias_L581_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg0) (.str "SunOS") (.bool true)) →
    (ConcreteCompare 18 (arg1) (.str "5") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P f rt k_7 arg0 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_system_alias_L581_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_7 arg0 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (res13 : Val) (sl15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_uname_result___reduce___L916_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "uname_result" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "len" (g7)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_fields" (a10)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a10])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp2 (rt12) 10 (call11) (Val.int 1) (res13)) →
    (ConcreteGetItem ({ rt12 with heap := (rt12).heap.push (.slice (.none) (res13) .none) }) (call5) (.ref (rt12).heap.size) (sl15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.ref ({ rt12 with heap := (rt12).heap.push (.slice (.none) (res13) .none) }).heap.size) { { { rt12 with heap := (rt12).heap.push (.slice (.none) (res13) .none) } with heap := ({ rt12 with heap := (rt12).heap.push (.slice (.none) (res13) .none) }).heap.push (.tuple ([g1, sl15] : List Val).toArray) } with pyRecursionRemaining := ({ { rt12 with heap := (rt12).heap.push (.slice (.none) (res13) .none) } with heap := ({ rt12 with heap := (rt12).heap.push (.slice (.none) (res13) .none) }).heap.push (.tuple ([g1, sl15] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 rt12 g1 g3 arg0 call5 g7 a10 call11 res13 sl15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 hlg_7 hga_8 hcall_1 hp_12 hbo_13 hgi_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt16 := { rt14 with heap := (rt14).heap.push (.slice (.none) (res13) .none) }
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_uname_result___reduce___L916_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 g1 g3 arg0 call5 g7 a10 call11 res13 sl15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_14)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_uname_result__make_L901_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_uname_result__make_L901_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_2 : Val) (arg6 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_win32_ver_L461_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg6)) } = rt1) →
    (6 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "_win32_ver" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 5 } (ev2) (rt3))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt1 rt3 k_2 arg6 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_platform_py_win32_ver_L461_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 arg6 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py_UID___init___L81_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteCompare 188 (arg1) (.int (18446744073709551616)) (.bool false)) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool false)) →
    (ConcreteAttrWrite (rt6) (rt13) (arg0) "data" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt6 rt13 g1 arg1 g3 call5 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hcm_9 hcm_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py_UID___init___L81_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 g1 arg1 g3 call5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt15 : Rt) (rt22 : Rt) (k_11 : Val) (k_14 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a7 : Val) (m9 : Val) (call11 : Val) (a14 : Val) (a17 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__BinaryPlistWriter__write_object_L774_code k_11 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_getrefnum" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "_fp" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "tell" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "_object_offsets" (a14)) →
    (ConcreteSetItem (rt12) (rt15) (a14) (call4) (call11)) →
    ((arg1 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt15) (arg0) "_fp" (a17)) →
    (ConcreteMethodRead (rt15) (a17) "write" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.bytes [0]])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt5 rt12 rt15 rt22 k_11 k_14 arg0 m2 arg1 call4 a7 m9 call11 a14 a17 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hgm_9 hcall_1 hp_13 hga_14 hsi_15 hp_16 hga_17 hgm_18 hcall_2 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt13 := rt12
  let rt16 := rt15
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__BinaryPlistWriter__write_object_L774_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 rt13 rt15 rt16 rt18 rt22 k_11 k_14 arg0 m2 .null arg1 call4 a7 m9 .null call11 a14 a17 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_15) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt18 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (arg1 : Val) (a15 : Val) (res16 : Val) (m20 : Val) (res22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__DumbXMLWriter_end_element_L317_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_indent_level" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stack" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "pop" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteCompare 88 (call10) (arg1) (.bool true)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_indent_level" (a15)) →
    (ConcreteBinOp2 (rt11) 23 (a15) (Val.int 1) (res16)) →
    (ConcreteAttrWrite (rt11) (rt18) (arg0) "_indent_level" (res16)) →
    (ConcreteMethodRead (rt18) (arg0) "writeln" (m20)) →
    (ConcreteBinOp2 (rt18) 6 (.str "</%s>") (arg1) (res22)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [res22])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt11 rt18 rt25 arg0 a2 a6 m8 call10 arg1 a15 res16 m20 res22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hga_4 hgm_5 hcall_0 hp_9 hcm_10 hga_11 hbo_12 hsa_13 hgm_14 hbo_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt19 := rt18
  let rt23 := rt19
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__DumbXMLWriter_end_element_L317_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 rt12 rt14 rt17 rt18 rt19 rt23 rt25 arg0 a2 a6 m8 .null call10 arg1 a15 res16 m20 .null res22 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt17 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_begin_dict_L253_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dict_type" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "add_object" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [call4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "stack" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "append" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call4])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt5 rt10 rt17 arg0 m2 call4 m7 call9 a12 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hga_12 hgm_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_begin_dict_L253_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt13 rt17 arg0 m2 .null call4 m7 .null call9 a12 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (m7 : Val) (call9 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_end_data_L297_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add_object" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_decode_base64" (g4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_data" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt10 rt12 rt14 arg0 m2 g4 m7 call9 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11 hcall_2 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_end_data_L297_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 arg0 m2 .null g4 m7 .null call9 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_15

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt15 : Rt) (rt17 : Rt) (k_0 : Val) (arg0 : Val) (m2 : Val) (g4 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (callkw14 : Val) (call16 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_end_date_L300_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add_object" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_date_from_string" (g4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_data" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_aware_datetime" (a12)) →
    (kwNames (k_0) (rt10) = .ok kw13 (rt10)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [call9, a12])) (kw13) (rt10) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [callkw14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt10 rt15 rt17 k_0 arg0 m2 g4 m7 call9 a12 callkw14 call16 kw13 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hgm_3 hcall_0 hp_7 hga_8 hp_9 hcall_1 hp_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_end_date_L300_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt17 k_0 arg0 m2 .null g4 m7 .null call9 a12 callkw14 call16 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (m7 : Val) (call9 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_end_real_L291_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add_object" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_data" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt10 rt12 rt14 arg0 m2 g4 m7 call9 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11 hcall_2 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_end_real_L291_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 arg0 m2 .null g4 m7 .null call9 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_15

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (rt20 : Rt) (rt25 : Rt) (rt32 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (a7 : Val) (a9 : Val) (a12 : Val) (a14 : Val) (a17 : Val) (a19 : Val) (a22 : Val) (a24 : Val) (a27 : Val) (m29 : Val) (arg1 : Val) (call31 : Val) (a34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_parse_L201_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ParserCreate" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "parser" (call3)) →
    (ConcreteAttrRead2 (rt5) (arg0) "handle_begin_element" (a7)) →
    (ConcreteAttrRead2 (rt5) (arg0) "parser" (a9)) →
    (ConcreteAttrWrite (rt5) (rt10) (a9) "StartElementHandler" (a7)) →
    (ConcreteAttrRead2 (rt10) (arg0) "handle_end_element" (a12)) →
    (ConcreteAttrRead2 (rt10) (arg0) "parser" (a14)) →
    (ConcreteAttrWrite (rt10) (rt15) (a14) "EndElementHandler" (a12)) →
    (ConcreteAttrRead2 (rt15) (arg0) "handle_data" (a17)) →
    (ConcreteAttrRead2 (rt15) (arg0) "parser" (a19)) →
    (ConcreteAttrWrite (rt15) (rt20) (a19) "CharacterDataHandler" (a17)) →
    (ConcreteAttrRead2 (rt20) (arg0) "handle_entity_decl" (a22)) →
    (ConcreteAttrRead2 (rt20) (arg0) "parser" (a24)) →
    (ConcreteAttrWrite (rt20) (rt25) (a24) "EntityDeclHandler" (a22)) →
    (ConcreteAttrRead2 (rt25) (arg0) "parser" (a27)) →
    (ConcreteMethodRead (rt25) (a27) "ParseFile" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [arg1])) ([]) (rt25) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteAttrRead2 (rt32) (arg0) "root" (a34)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (a34) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt4 rt5 rt10 rt15 rt20 rt25 rt32 g1 call3 arg0 a7 a9 a12 a14 a17 a19 a22 a24 a27 m29 arg1 call31 a34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hsa_7 hga_8 hga_9 hsa_10 hga_11 hga_12 hsa_13 hga_14 hga_15 hsa_16 hga_17 hga_18 hsa_19 hga_20 hgm_21 hcall_1 hp_25 hga_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt20
  let rt23 := rt21
  let rt26 := rt25
  let rt28 := rt26
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistParser_parse_L201_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt6 rt8 rt10 rt11 rt13 rt15 rt16 rt18 rt20 rt21 rt23 rt25 rt26 rt28 rt32 rt33 g1 call3 arg0 a7 a9 a12 a14 a17 a19 a22 a24 a27 m29 .null arg1 call31 a34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistWriter_write_bytes_L395_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "begin_element" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__PlistWriter_write_bytes_L395_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__date_from_string_L140_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_dateParser" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__date_from_string_L140_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (rt22 : Rt) (rt27 : Rt) (rt32 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (m24 : Val) (call26 : Val) (m29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__escape_L181_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_controlCharPat" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "search" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    ((call6 : Val) = Val.none) →
    (ConcreteMethodRead (rt7) (arg0) "replace" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "\r\n", .str "\n"])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt12) (call11) "replace" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "\r", .str "\n"])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt17) (call16) "replace" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "&", .str "&amp;"])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt22) (call21) "replace" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "<", .str "&lt;"])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt27) (call26) "replace" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [.str ">", .str "&gt;"])) ([]) (rt27) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt7 rt12 rt17 rt22 rt27 rt32 g1 m4 arg0 call6 m9 call11 m14 call16 m19 call21 m24 call26 m29 call31 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hgm_15 hcall_2 hp_19 hp_20 hgm_21 hcall_3 hp_25 hp_26 hgm_27 hcall_4 hp_31 hp_32 hgm_33 hcall_5 hp_37 hp_38
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt13 := rt12
  let rt18 := rt17
  let rt23 := rt22
  let rt28 := rt27
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_plistlib_py__escape_L181_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt12 rt13 rt17 rt18 rt22 rt23 rt27 rt28 rt32 g1 m4 .null arg0 call6 m9 .null call11 m14 .null call16 m19 .null call21 m24 .null call26 m29 .null call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 hp_38

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt17 : Rt) (k_0 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (a14 : Val) (callkw16 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_SSL__create_socket_L451_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "POP3" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_create_socket" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "context" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "wrap_socket" (m11)) →
    (ConcreteAttrRead2 (rt7) (arg0) "host" (a14)) →
    (kwNames (k_0) (rt7) = .ok kw15 (rt7)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call6, a14])) (kw15) (rt7) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (callkw16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt7 rt17 k_0 g1 m4 arg0 arg1 call6 a9 m11 a14 callkw16 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hgm_10 hga_11 hp_12 hcall_1 hp_16 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt10 := rt8
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_SSL__create_socket_L451_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt13 rt17 k_0 g1 m4 .null arg0 arg1 call6 a9 m11 .null a14 callkw16 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt15 : Rt) (rt29 : Rt) (k_4 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (g6 : Val) (res8 : Val) (call10 : Val) (g12 : Val) (call14 : Val) (g16 : Val) (a21 : Val) (g26 : Val) (call28 : Val) (sl30 : Val) (g32 : Val) (sl36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__getline_L134_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "file" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "readline" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_MAXLINE" (g6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (g6) (Val.int 1) (res8)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [res8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "len" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call10])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteGlobalRead (rt15) f "_MAXLINE" (g16)) →
    (ConcreteCompare 148 (call14) (g16) (.bool false)) →
    (ConcreteAttrRead2 (rt15) (arg0) "_debugging" (a21)) →
    (ConcreteCompare 148 (a21) (Val.int 1) (.bool false)) →
    (ConcreteTruthy (rt15) (call10) true) →
    (ConcreteGlobalRead (rt15) f "len" (g26)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [call10])) ([]) (rt15) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGetItem ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }) (call10) (.ref (rt29).heap.size) (sl30)) →
    (ConcreteGlobalRead ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }) f "CRLF" (g32)) →
    (ConcreteCompare 88 (sl30) (g32) (.bool true)) →
    (ConcreteGetItem ({ { rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) }) (call10) (.ref ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }).heap.size) (sl36)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.ref ({ { rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) }).heap.size) { { { { rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) } with heap := ({ { rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) }).heap.push (.tuple ([sl36, call28] : List Val).toArray) } with pyRecursionRemaining := ({ { { rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) } with heap := ({ { rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }).heap.push (.slice (.none) (.int (-2)) .none) }).heap.push (.tuple ([sl36, call28] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt11 rt15 rt29 k_4 arg0 a2 m4 g6 res8 call10 g12 call14 g16 a21 g26 call28 sl30 g32 sl36 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hlg_3 hbo_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 hlg_15 hcm_16 hga_17 hcm_18 htr_19 hlg_20 hcall_2 hp_24 hp_25 hgi_26 hlg_27 hcm_28 hgi_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt3
  let rt9 := rt7
  let rt13 := rt11
  let rt17 := rt15
  let rt18 := rt17
  let rt20 := rt18
  let rt22 := rt20
  let rt25 := rt22
  let rt27 := rt25
  let rt31 := { rt29 with heap := (rt29).heap.push (.slice (.int (-2)) (.none) .none) }
  let rt33 := rt31
  let rt34 := rt33
  let rt37 := { rt34 with heap := (rt34).heap.push (.slice (.none) (.int (-2)) .none) }
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__getline_L134_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 rt13 rt15 rt17 rt18 rt20 rt22 rt25 rt27 rt29 rt31 rt33 rt34 rt37 k_4 arg0 a2 m4 .null g6 res8 call10 g12 call14 g16 a21 g26 call28 sl30 g32 sl36
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_29)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__getlongresp_L165_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_getresp" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__getlongresp_L165_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__getresp_L155_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_getline" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__getresp_L155_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt21 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (arg1 : Val) (call9 : Val) (a12 : Val) (m14 : Val) (g16 : Val) (res18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__putline_L114_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_debugging" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 1) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "audit" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [.str "poplib.putline", arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "sock" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "sendall" (m14)) →
    (ConcreteGlobalRead (rt10) f "CRLF" (g16)) →
    (ConcreteBinOp2 (rt10) 0 (arg1) (g16) (res18)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [res18])) ([]) (rt10) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt10 rt21 arg0 a2 g5 a8 arg1 call9 a12 m14 g16 res18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hlg_4 hga_5 hcall_0 hp_9 hga_10 hgm_11 hlg_12 hbo_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt10
  let rt13 := rt11
  let rt17 := rt13
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3__putline_L114_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt13 rt17 rt19 rt21 arg0 a2 g5 a8 arg1 call9 a12 m14 .null g16 res18 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt19 : Rt) (rt24 : Rt) (rt31 : Rt) (rt36 : Rt) (rt41 : Rt) (rt43 : Rt) (rt45 : Rt) (g1 : Val) (arg2 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a8 : Val) (m10 : Val) (a13 : Val) (call14 : Val) (mod18 : Val) (m21 : Val) (call23 : Val) (res25 : Val) (m28 : Val) (call30 : Val) (m33 : Val) (call35 : Val) (m38 : Val) (arg1 : Val) (call44 : Val) (cv40 : String) (cv42 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_apop_L331_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "encoding" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "timestamp" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "match" (m10)) →
    (ConcreteAttrRead2 (rt6) (arg0) "welcome" (a13)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a13])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt15) (call14) true) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "hashlib" (.none) (Val.int 0) (rt15) (rt19) (mod18)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt19) (call14) "group" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [Val.int 1])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteBinOp2 (rt24) 0 (call23) (call5) (res25)) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt24) (mod18) "md5" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [res25])) ([]) (rt24) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteMethodRead (rt31) (call30) "hexdigest" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt36) (arg0) "_shortcmd" (m38)) →
    (ConcreteExtStr ext (arg1) (rt36) (rt41) (.str cv40)) →
    (ConcreteExtStr ext (call35) (rt41) (rt43) (.str cv42)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [.str (String.join (([Val.str "APOP ", Val.str cv40, Val.str " ", Val.str cv42] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (call44) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 rt15 rt19 rt24 rt31 rt36 rt41 rt43 rt45 g1 arg2 arg0 a4 call5 a8 m10 a13 call14 mod18 m21 call23 res25 m28 call30 m33 call35 m38 arg1 call44 cv40 cv42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hp_9 hga_10 hgm_11 hga_12 hcall_1 hp_16 hp_17 htr_18 him_19 hp_20 hgm_21 hcall_2 hp_25 hbo_26 hp_27 hgm_28 hcall_3 hp_32 hgm_33 hcall_4 hp_37 hp_38 hgm_39 hst_40 hst_41 hcall_5 hp_45
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt17 := rt15
  let rt20 := rt19
  let rt26 := rt24
  let rt27 := rt26
  let rt32 := rt31
  let rt37 := rt36
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_apop_L331_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt12 rt15 rt17 rt19 rt20 rt24 rt26 rt27 rt31 rt32 rt36 rt37 rt41 rt43 rt45 g1 arg2 arg0 a4 call5 a8 m10 .null a13 call14 mod18 m21 .null call23 res25 m28 .null call30 m33 .null call35 m38 .null arg1 call44 cv40 cv42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_19 fr)) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_40) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_41) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_45

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (k_1 : Val) (fn1 : Val) (mp3 : Val) (arg0 : Val) (ev6 : Val) (g8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_capa_L379_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (1 < f.fast.size) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (2 < f.fast.size) →
    (ConcreteMethodErr (rt4) (rt7) (arg0) "_longcmd" (ev6)) →
    (ConcreteGlobalRead (setExcInfoVal (ev6) (tracebackHere P { f with instrPtr := 9 } (ev6) (rt7))) f "error_proto" (g8)) →
    (checkExceptTypeValid (g8) (setExcInfoVal (ev6) (tracebackHere P { f with instrPtr := 9 } (ev6) (rt7))) = .ok () rt10) →
    (givenMatches (ev6) 8 (g8) (rt10) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .error (.exc (ev6)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 9 } (ev6) (rt7)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 9 } (ev6) (rt7)))) (rt12)).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 rt4 rt7 rt10 rt12 k_1 fn1 mp3 arg0 ev6 g8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_5 hgme_6 hlg_7 hp_8 hp_9
  let rt5 := rt4
  let rt9 := setExcInfoVal (ev6) (tracebackHere P { f with instrPtr := 9 } (ev6) (rt7))
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_capa_L379_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt12 k_1 fn1 mp3 arg0 ev6 g8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun e => concrete_dictFromItems_nil e _ _) hp_5 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 hp_9

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt18 : Rt) (rt26 : Rt) (rt32 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (g15 : Val) (call17 : Val) (g21 : Val) (res23 : Val) (call25 : Val) (g27 : Val) (res29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_stat_L223_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_shortcmd" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "STAT"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "split" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (arg0) "_debugging" (a12)) →
    (ConcreteTruthy (rt10) (a12) false) →
    (ConcreteGlobalRead (rt10) f "len" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call9])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteCompare 18 (call17) (Val.int 3) (.bool false)) →
    (ConcreteGlobalRead (rt18) f "int" (g21)) →
    (ConcreteBinOp2 (rt18) 26 (call9) (Val.int 1) (res23)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [res23])) ([]) (rt18) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt26) f "int" (g27)) →
    (ConcreteBinOp2 (rt26) 26 (call9) (Val.int 2) (res29)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [res29])) ([]) (rt26) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.ref (rt32).heap.size) { { rt32 with heap := (rt32).heap.push (.tuple ([call25, call31] : List Val).toArray) } with pyRecursionRemaining := ({ rt32 with heap := (rt32).heap.push (.tuple ([call25, call31] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt5 rt10 rt18 rt26 rt32 arg0 m2 call4 m7 call9 a12 g15 call17 g21 res23 call25 g27 res29 call31 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hp_12 hga_13 htr_14 hlg_15 hcall_2 hp_19 hcm_20 hlg_21 hbo_22 hcall_3 hp_26 hp_27 hlg_28 hbo_29 hcall_4 hp_33 hp_34
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt19 := rt18
  let rt22 := rt19
  let rt24 := rt22
  let rt28 := rt26
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_poplib_py_POP3_stat_L223_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt30 rt32 arg0 m2 .null call4 m7 .null call9 a12 g15 call17 g21 res23 call25 g27 res29 call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 hp_34

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt15 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (res16 : Val) (sl18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22au.w22au_Lib_posixpath_py_basename_L167_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fspath" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_get_sep" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call5])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt10) (call5) "rfind" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call9])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteBinOp2 (rt15) 0 (call14) (Val.int 1) (res16)) →
    (2 < f.fast.size) →
    (ConcreteGetItem ({ rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) }) (call5) (.ref (rt15).heap.size) (sl18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (sl18) { { rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) } with pyRecursionRemaining := ({ rt15 with heap := (rt15).heap.push (.slice (res16) (.none) .none) }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 rt10 rt15 g1 a4 arg0 call5 g7 call9 m12 call14 res16 sl18 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hbo_19 hp_20 hgi_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt17 := rt15
  let rt19 := { rt17 with heap := (rt17).heap.push (.slice (res16) (.none) .none) }
  have hw := (PyLean.Bytecode.Wave22au.w22au_Lib_posixpath_py_basename_L167_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt15 rt17 rt19 g1 a4 arg0 call5 g7 call9 m12 .null call14 res16 sl18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_21)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_commonpath_L561_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "tuple" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 k_7 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_commonpath_L561_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt15 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (res16 : Val) (sl18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_dirname_L177_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fspath" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_get_sep" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call5])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt10) (call5) "rfind" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call9])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteBinOp2 (rt15) 0 (call14) (Val.int 1) (res16)) →
    (2 < f.fast.size) →
    (ConcreteGetItem ({ rt15 with heap := (rt15).heap.push (.slice (.none) (res16) .none) }) (call5) (.ref (rt15).heap.size) (sl18)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt15 with heap := (rt15).heap.push (.slice (.none) (res16) .none) }) (sl18) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (sl18) { { rt15 with heap := (rt15).heap.push (.slice (.none) (res16) .none) } with pyRecursionRemaining := ({ rt15 with heap := (rt15).heap.push (.slice (.none) (res16) .none) }).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 rt10 rt15 g1 a4 arg0 call5 g7 call9 m12 call14 res16 sl18 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hbo_19 hp_20 hgi_21 hp_22 htr_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt17 := rt15
  let rt19 := { rt17 with heap := (rt17).heap.push (.slice (.none) (res16) .none) }
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_dirname_L177_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt15 rt17 rt19 rt21 g1 a4 arg0 call5 g7 call9 m12 .null call14 res16 sl18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_21) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt15 : Rt) (k_8 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (g4 : Val) (a7 : Val) (arg0 : Val) (call8 : Val) (g10 : Val) (g12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_expandvars_L292_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg6)) } = rt3) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "os" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "fspath" (a7)) →
    (ConcreteExtCall2 ext (a7) ((withSelf (.null) [arg0])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "isinstance" (g10)) →
    (ConcreteGlobalRead (rt9) f "bytes" (g12)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8, g12])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) true) →
    (ConcreteContains (rt15) (call8) (.bytes [36]) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call8) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 rt15 k_8 arg4 arg5 arg6 g4 a7 arg0 call8 g10 g12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hga_11 hcall_0 hp_15 hp_16 hlg_17 hlg_18 hcall_1 hp_22 htr_23 hct_24
  let rt5 := rt3
  let rt6 := rt5
  let rt11 := rt9
  let rt13 := rt11
  let rt17 := rt15
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_expandvars_L292_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt11 rt13 rt15 rt17 rt19 k_8 arg4 arg5 arg6 g4 a7 arg0 call8 g10 g12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_24)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt20 : Rt) (rt25 : Rt) (rt29 : Rt) (rt34 : Rt) (rt46 : Rt) (rt48 : Rt) (rt52 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (arg1 : Val) (g17 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (g26 : Val) (call28 : Val) (m31 : Val) (call33 : Val) (g39 : Val) (g41 : Val) (a44 : Val) (call45 : Val) (call47 : Val) (g49 : Val) (call51 : Val) (res53 : Val) (res55 : Val) (sl57 : Val) (res59 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_relpath_L518_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fspath" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "bytes" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [call5, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "abspath" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [.str "."])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteMethodRead (rt20) (call19) "lstrip" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [.str "/"])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt25) f "abspath" (g26)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [call5])) ([]) (rt25) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (call28) "lstrip" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [.str "/"])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt34) (call24) false) →
    (7 < f.fast.size) →
    (ConcreteTruthy ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }) (call33) false) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) f "len" (g39)) →
    (ConcreteGlobalRead ({ { rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) f "genericpath" (g41)) →
    (ConcreteAttrRead2 ({ { rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (g41) "_commonprefix" (a44)) →
    (ConcreteExtCall2 ext (a44) ((withSelf (.null) [.ref ({ { rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }).heap.size])) ([]) ({ { { rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([.ref (rt34).heap.size, .ref ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.size] : List Val).toArray) }) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [call45])) ([]) (rt46) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead ({ rt48 with heap := (rt48).heap.push (.list ([.str ".."] : List Val).toArray) }) f "len" (g49)) →
    (ConcreteExtCall2 ext (g49) ((withSelf (.null) [.ref (rt34).heap.size])) ([]) ({ rt48 with heap := (rt48).heap.push (.list ([.str ".."] : List Val).toArray) }) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteBinOp2 (rt52) 10 (call51) (call47) (res53)) →
    (ConcreteBinOp2 (rt52) 5 (.ref (rt48).heap.size) (res53) (res55)) →
    (ConcreteGetItem ({ rt52 with heap := (rt52).heap.push (.slice (call47) (.none) .none) }) (.ref ({ rt34 with heap := (rt34).heap.push (.list ([] : List Val).toArray) }).heap.size) (.ref (rt52).heap.size) (sl57)) →
    (ConcreteBinOp2 ({ rt52 with heap := (rt52).heap.push (.slice (call47) (.none) .none) }) 0 (res55) (sl57) (res59)) →
    (10 < f.fast.size) →
    (ConcreteTruthy ({ rt52 with heap := (rt52).heap.push (.slice (call47) (.none) .none) }) (res59) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 80) f none rt = .ok (.str ".") { { rt52 with heap := (rt52).heap.push (.slice (call47) (.none) .none) } with pyRecursionRemaining := ({ rt52 with heap := (rt52).heap.push (.slice (call47) (.none) .none) }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt6 rt14 rt20 rt25 rt29 rt34 rt46 rt48 rt52 g1 a4 arg0 call5 g9 g11 call13 arg1 g17 call19 m22 call24 g26 call28 m31 call33 g39 g41 a44 call45 call47 g49 call51 res53 res55 sl57 res59 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 htr_9 hlg_10 hlg_11 hcall_1 hp_15 htr_16 hp_17 hp_18 hp_19 hp_20 hp_21 hlg_22 hcall_2 hp_26 hgm_27 hcall_3 hp_31 hp_32 hlg_33 hcall_4 hp_37 hgm_38 hcall_5 hp_42 hp_43 htr_44 hp_45 htr_46 hp_47 hlg_48 hlg_49 hga_50 hcall_6 hp_54 hcall_7 hp_58 hp_59 hlg_60 hcall_8 hp_64 hbo_65 hbo_66 hgi_67 hbo_68 hp_69 htr_70
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt21 := rt20
  let rt27 := rt25
  let rt30 := rt29
  let rt36 := rt34
  let rt38 := { rt36 with heap := (rt36).heap.push (.list ([] : List Val).toArray) }
  let rt40 := { rt38 with heap := (rt38).heap.push (.list ([] : List Val).toArray) }
  let rt42 := rt40
  let rt43 := rt42
  let rt50 := { rt48 with heap := (rt48).heap.push (.list ([.str ".."] : List Val).toArray) }
  let rt54 := rt52
  let rt56 := rt54
  let rt58 := { rt56 with heap := (rt56).heap.push (.slice (call47) (.none) .none) }
  let rt60 := rt58
  let rt62 := rt60
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_posixpath_py_relpath_L518_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt25 rt27 rt29 rt30 rt34 rt36 rt38 rt40 rt42 rt43 rt46 rt48 rt50 rt52 rt54 rt56 rt58 rt60 rt62 g1 a4 arg0 call5 g9 g11 call13 arg1 g17 call19 m22 .null call24 g26 call28 m31 .null call33 g39 g41 a44 call45 call47 g49 call51 res53 res55 sl57 res59
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) hp_17 hp_18 hp_19 hp_20 hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_44) hp_45 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_46) hp_47 (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_54 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_58 hp_59 (concrete_loadGlobal_of_read _ _ _ _ hlg_60) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_64 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_65) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_66) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_67) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_68) hp_69 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_70)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt22 : Rt) (rt23 : Rt) (rt27 : Rt) (rt28 : Rt) (rt29 : Rt) (rt30 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg2 : Val) (call7 : Val) (arg3 : Val) (arg5 : Val) (arg0 : Val) (arg4 : Val) (g19 : Val) (call21 : Val) (g24 : Val) (arg6 : Val) (call26 : Val) (arg7 : Val) (arg8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter___init___L115_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "int" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg2])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 18 (call3) (Val.int 0) (.bool false)) →
    ((arg3 : Val) = Val.none) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteTruthy (rt8) (arg5) false) →
    (ConcreteAttrWrite (rt8) (rt15) (arg0) "_depth" (arg3)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_indent_per_level" (call3)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_width" (call7)) →
    ((arg4 : Val) ≠ Val.none) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_stream" (arg4)) →
    (ConcreteGlobalRead (rt18) f "bool" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg5])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "_compact" (call21)) →
    (ConcreteGlobalRead (rt23) f "bool" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg6])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "_expand" (call26)) →
    (ConcreteAttrWrite (rt28) (rt29) (arg0) "_sort_dicts" (arg7)) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "_underscore_numbers" (arg8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt4 rt8 rt15 rt16 rt17 rt18 rt22 rt23 rt27 rt28 rt29 rt30 g1 arg1 call3 g5 arg2 call7 arg3 arg5 arg0 arg4 g19 call21 g24 arg6 call26 arg7 arg8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 hcall_0 hp_13 hp_14 hlg_15 hcall_1 hp_19 hp_20 hcm_21 hp_22 htr_23 htr_24 hsa_25 hsa_26 hsa_27 hp_28 hsa_29 hlg_30 hcall_2 hp_34 hsa_35 hlg_36 hcall_3 hp_40 hsa_41 hsa_42 hsa_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  let rt20 := rt18
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter___init___L115_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt15 rt16 rt17 rt18 rt20 rt22 rt23 rt25 rt27 rt28 rt29 rt30 g1 arg1 call3 g5 arg2 call7 arg3 arg5 arg0 arg4 g19 call21 g24 arg6 call26 arg7 arg8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) hp_28 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_40 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_42) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_43)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt7 : Rt) (rt16 : Rt) (rt18 : Rt) (rt19 : Rt) (rt20 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (g4 : Val) (arg1 : Val) (call6 : Val) (arg5 : Val) (arg2 : Val) (m11 : Val) (g13 : Val) (call15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_L189_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[5]? = some arg5) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pending_prefix_len" (a2)) →
    (7 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_pending_prefix_len" (Val.int 0)) →
    (ConcreteGlobalRead (rt3) f "id" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg1])) ([]) (rt3) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteContains (rt7) (arg5) (call6) true) →
    (ConcreteMethodRead (rt7) (arg2) "write" (m11)) →
    (ConcreteGlobalRead (rt7) f "_recursion" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg1])) ([]) (rt7) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call15])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_recursive" (.bool true)) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "_readable" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt3 rt7 rt16 rt18 rt19 rt20 k_1 arg0 a2 g4 arg1 call6 arg5 arg2 m11 g13 call15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hsa_6 hlg_7 hcall_0 hp_11 hp_12 hct_13 hgm_14 hlg_15 hcall_1 hp_19 hcall_2 hp_23 hsa_24 hsa_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt9 := rt7
  let rt10 := rt9
  let rt14 := rt10
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_L189_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt10 rt14 rt16 rt18 rt19 rt20 k_1 arg0 a2 g4 arg1 call6 arg5 arg2 m11 .null g13 call15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_dict_items_L555_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) "write" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_dict_items_L555_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt25 : Rt) (rt29 : Rt) (arg2 : Val) (a2 : Val) (arg3 : Val) (arg0 : Val) (a4 : Val) (res5 : Val) (m8 : Val) (call10 : Val) (res12 : Val) (res14 : Val) (a17 : Val) (res18 : Val) (res20 : Val) (g22 : Val) (arg1 : Val) (call24 : Val) (g26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_items_L607_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (a2)) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_indent_per_level" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (arg3) (a4) (res5)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_write_indent_padding" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteBinOp2 (rt11) 5 (.str " ") (res5) (res12)) →
    (ConcreteBinOp2 (rt11) 0 (.str ",\n") (res12) (res14)) →
    (8 < f.fast.size) →
    (9 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_width" (a17)) →
    (ConcreteBinOp2 (rt11) 10 (a17) (res5) (res18)) →
    (ConcreteBinOp2 (rt11) 0 (res18) (Val.int 1) (res20)) →
    (10 < f.fast.size) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "iter" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg1])) ([]) (rt11) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (12 < f.fast.size) →
    (ConcreteGlobalRead (rt25) f "next" (g26)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [call24])) ([]) (rt25) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (13 < f.fast.size) →
    (14 < f.fast.size) →
    (ConcreteTruthy (rt29) (.bool false) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt11 rt25 rt29 arg2 a2 arg3 arg0 a4 res5 m8 call10 res12 res14 a17 res18 res20 g22 arg1 call24 g26 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hga_6 hbo_7 hp_8 hgm_9 hcall_0 hp_13 hbo_14 hbo_15 hp_16 hp_17 hga_18 hbo_19 hbo_20 hp_21 hp_22 hlg_23 hcall_1 hp_27 hp_28 hlg_29 hcall_2 hp_33 hp_34 hp_35 htr_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  let rt21 := rt19
  let rt23 := rt21
  let rt27 := rt25
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_items_L607_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt11 rt13 rt15 rt16 rt19 rt21 rt23 rt25 rt27 rt29 rt31 arg2 a2 arg3 arg0 a4 res5 m8 .null call10 res12 res14 a17 res18 res20 g22 arg1 call24 g26 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_27 hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_33 hp_34 hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_namespace_items_L580_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) "write" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__format_namespace_items_L580_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt22 : Rt) (rt28 : Rt) (rt33 : Rt) (rt35 : Rt) (arg2 : Val) (a2 : Val) (arg0 : Val) (m4 : Val) (arg3 : Val) (call6 : Val) (call8 : Val) (a11 : Val) (res14 : Val) (m17 : Val) (g19 : Val) (arg1 : Val) (call21 : Val) (arg4 : Val) (res23 : Val) (arg5 : Val) (arg6 : Val) (res25 : Val) (call27 : Val) (m30 : Val) (call32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_bytearray_L507_code)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (a2)) →
    (7 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_format_block_start" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "bytearray(", arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "_expand" (a11)) →
    (ConcreteTruthy (rt9) (a11) false) →
    (ConcreteBinOp2 (rt9) 0 (arg3) (Val.int 10) (res14)) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt9) (arg0) "_pprint_bytes" (m17)) →
    (ConcreteGlobalRead (rt9) f "bytes" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg1])) ([]) (rt9) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp2 (rt22) 0 (arg4) (Val.int 1) (res23)) →
    (ConcreteBinOp2 (rt22) 0 (arg6) (Val.int 1) (res25)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [call21, arg2, res14, res23, arg5, res25])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteMethodRead (rt28) (arg0) "_format_block_end" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [.str ")", arg3])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [call32])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt7 rt9 rt22 rt28 rt33 rt35 arg2 a2 arg0 m4 arg3 call6 call8 a11 res14 m17 g19 arg1 call21 arg4 res23 arg5 arg6 res25 call27 m30 call32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hga_7 hp_8 hgm_9 hcall_0 hp_13 hcall_1 hp_17 hga_18 htr_19 hbo_20 hp_21 hgm_22 hlg_23 hcall_2 hp_27 hbo_28 hbo_29 hcall_3 hp_33 hgm_34 hcall_4 hp_38 hcall_5 hp_42
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt13
  let rt16 := rt15
  let rt20 := rt16
  let rt24 := rt22
  let rt26 := rt24
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_bytearray_L507_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt13 rt15 rt16 rt20 rt22 rt24 rt26 rt28 rt29 rt33 rt35 arg2 a2 arg0 m4 .null arg3 call6 call8 a11 res14 m17 .null g19 arg1 call21 arg4 res23 arg5 arg6 res25 call27 m30 .null call32 call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt14 : Rt) (arg2 : Val) (a2 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (g9 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_bytes_L483_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (a2)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 58 (call5) (Val.int 4) (.bool true)) →
    (ConcreteGlobalRead (rt6) f "repr" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt6 rt12 rt14 arg2 a2 g3 arg1 call5 g9 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hlg_4 hcall_0 hp_8 hcm_9 hlg_10 hcall_1 hp_14 hcall_2 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_bytes_L483_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt12 rt14 arg2 a2 g3 arg1 call5 g9 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt17 : Rt) (g1 : Val) (arg1 : Val) (a4 : Val) (call5 : Val) (arg2 : Val) (m10 : Val) (g12 : Val) (call14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_chain_map_L702_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "maps" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteMethodRead (rt6) (arg2) "write" (m10)) →
    (ConcreteGlobalRead (rt6) f "repr" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg1])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [call14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt6 rt15 rt17 g1 arg1 a4 call5 arg2 m10 g12 call14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 htr_8 hgm_9 hlg_10 hcall_1 hp_14 hcall_2 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt9
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_chain_map_L702_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt13 rt15 rt17 g1 arg1 a4 call5 arg2 m10 .null g12 call14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (m8 : Val) (g10 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_counter_L682_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteMethodRead (rt4) (arg2) "write" (m8)) →
    (ConcreteGlobalRead (rt4) f "repr" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) (rt4) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt4 rt13 rt15 g1 arg1 call3 arg2 m8 g10 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hlg_9 hcall_1 hp_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt7
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_counter_L682_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt15 g1 arg1 call3 arg2 m8 .null g10 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_dataclass_L263_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "dataclasses" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_dataclass_L263_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (m8 : Val) (g10 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_default_dict_L665_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteMethodRead (rt4) (arg2) "write" (m8)) →
    (ConcreteGlobalRead (rt4) f "repr" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) (rt4) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt4 rt13 rt15 g1 arg1 call3 arg2 m8 g10 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hlg_9 hcall_1 hp_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt7
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_default_dict_L665_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt15 g1 arg1 call3 arg2 m8 .null g10 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (m8 : Val) (g10 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_deque_L725_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteMethodRead (rt4) (arg2) "write" (m8)) →
    (ConcreteGlobalRead (rt4) f "repr" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) (rt4) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt4 rt13 rt15 g1 arg1 call3 arg2 m8 g10 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hlg_9 hcall_1 hp_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt7
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_deque_L725_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt15 g1 arg1 call3 arg2 m8 .null g10 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt14 : Rt) (rt18 : Rt) (rt25 : Rt) (rt27 : Rt) (k_1 : Val) (arg2 : Val) (a2 : Val) (arg0 : Val) (m4 : Val) (arg3 : Val) (call6 : Val) (call8 : Val) (m11 : Val) (call13 : Val) (g15 : Val) (arg1 : Val) (call17 : Val) (m22 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_dict_L279_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (a2)) →
    (7 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_format_block_start" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "{", arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (arg0) "_write_indent_padding" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [a2])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "len" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg1])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteMethodRead (rt18) (arg0) "_format_block_end" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [.str "}", arg3])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt7 rt9 rt14 rt18 rt25 rt27 k_1 arg2 a2 arg0 m4 arg3 call6 call8 m11 call13 g15 arg1 call17 m22 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hgm_6 hcall_0 hp_10 hcall_1 hp_14 hgm_15 hcall_2 hp_19 hlg_20 hcall_3 hp_24 hp_25 htr_26 hgm_27 hcall_4 hp_31 hcall_5 hp_35
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt10 := rt9
  let rt16 := rt14
  let rt20 := rt18
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_dict_L279_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt14 rt16 rt18 rt20 rt21 rt25 rt27 k_1 arg2 a2 arg0 m4 .null arg3 call6 call8 m11 .null call13 g15 arg1 call17 m22 .null call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_35

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt23 : Rt) (rt25 : Rt) (rt29 : Rt) (rt36 : Rt) (rt38 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g9 : Val) (arg2 : Val) (a12 : Val) (m14 : Val) (a17 : Val) (a19 : Val) (res20 : Val) (arg3 : Val) (call22 : Val) (call24 : Val) (g26 : Val) (call28 : Val) (m33 : Val) (call35 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_dict_view_L340_code k_2)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dict_items_view" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "_safe_key" (g9)) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg2) "write" (a12)) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "_format_block_start" (m14)) →
    (ConcreteAttrRead2 (rt6) (arg1) "__class__" (a17)) →
    (ConcreteAttrRead2 (rt6) (a17) "__name__" (a19)) →
    (ConcreteBinOp2 (rt6) 0 (a19) (.str "([") (res20)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [res20, arg3])) ([]) (rt6) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteGlobalRead (rt25) f "len" (g26)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [arg1])) ([]) (rt25) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteTruthy (rt29) (call28) false) →
    (ConcreteMethodRead (rt29) (arg0) "_format_block_end" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [.str "])", arg3])) ([]) (rt29) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [call35])) ([]) (rt36) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt6 rt23 rt25 rt29 rt36 rt38 k_2 g1 arg1 arg0 a4 call5 g9 arg2 a12 m14 a17 a19 res20 arg3 call22 call24 g26 call28 m33 call35 call37 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 htr_10 hlg_11 hp_12 hga_13 hp_14 hgm_15 hga_16 hga_17 hbo_18 hcall_1 hp_22 hcall_2 hp_26 hlg_27 hcall_3 hp_31 htr_32 hgm_33 hcall_4 hp_37 hcall_5 hp_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt18 := rt16
  let rt21 := rt18
  let rt27 := rt25
  let rt31 := rt29
  let rt32 := rt31
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_dict_view_L340_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt16 rt18 rt21 rt23 rt25 rt27 rt29 rt31 rt32 rt36 rt38 k_2 g1 arg1 arg0 a4 call5 g9 arg2 a12 m14 .null a17 a19 res20 arg3 call22 call24 g26 call28 m33 .null call35 call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt16 : Rt) (k_2 : Val) (arg2 : Val) (a2 : Val) (arg1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_frozendict_L295_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (a2)) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "__class__" (a4)) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "repr" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt8 rt14 rt16 k_2 arg2 a2 arg1 a4 g5 call7 g11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hp_5 hlg_6 hcall_0 hp_10 htr_11 hlg_12 hcall_1 hp_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_frozendict_L295_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt12 rt14 rt16 k_2 arg2 a2 arg1 a4 g5 call7 g11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt29 : Rt) (rt34 : Rt) (rt39 : Rt) (arg1 : Val) (a2 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (arg3 : Val) (g9 : Val) (call11 : Val) (res13 : Val) (a16 : Val) (a18 : Val) (a20 : Val) (a22 : Val) (arg2 : Val) (m24 : Val) (res26 : Val) (call28 : Val) (m31 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (call33 : Val) (m36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_interpolation_L782_code)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_expand" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteBinOp2 (rt12) 13 (arg3) (call11) (res13)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (arg1) "value" (a16)) →
    (ConcreteAttrRead2 (rt12) (arg1) "expression" (a18)) →
    (ConcreteAttrRead2 (rt12) (arg1) "conversion" (a20)) →
    (ConcreteAttrRead2 (rt12) (arg1) "format_spec" (a22)) →
    (8 < f.fast.size) →
    (ConcreteMethodRead ({ rt12 with heap := (rt12).heap.push (.tuple ([a16, a18, a20, a22] : List Val).toArray) }) (arg2) "write" (m24)) →
    (ConcreteBinOp2 ({ rt12 with heap := (rt12).heap.push (.tuple ([a16, a18, a20, a22] : List Val).toArray) }) 0 (a4) (.str "(") (res26)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [res26])) ([]) ({ rt12 with heap := (rt12).heap.push (.tuple ([a16, a18, a20, a22] : List Val).toArray) }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "_format_items" (m31)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [.ref (rt12).heap.size, arg2, res13, arg4, arg5, arg6])) ([]) (rt29) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteMethodRead (rt34) (arg2) "write" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [.str ")"])) ([]) (rt34) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt12 rt29 rt34 rt39 arg1 a2 a4 arg0 a6 arg3 g9 call11 res13 a16 a18 a20 a22 arg2 m24 res26 call28 m31 arg4 arg5 arg6 call33 m36 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hga_7 hga_8 hp_9 hga_10 htr_11 hlg_12 hcall_0 hp_16 hbo_17 hp_18 hga_19 hga_20 hga_21 hga_22 hp_23 hgm_24 hbo_25 hcall_1 hp_29 hgm_30 hcall_2 hp_34 hgm_35 hcall_3 hp_39
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := { rt21 with heap := (rt21).heap.push (.tuple ([a16, a18, a20, a22] : List Val).toArray) }
  let rt27 := rt23
  let rt30 := rt29
  let rt35 := rt34
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_interpolation_L782_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt10 rt12 rt14 rt15 rt17 rt19 rt21 rt23 rt27 rt29 rt30 rt34 rt35 rt39 arg1 a2 a4 arg0 a6 arg3 g9 call11 res13 a16 a18 a20 a22 arg2 m24 .null res26 call28 m31 .null arg4 arg5 arg6 call33 m36 .null call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_39

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt17 : Rt) (rt25 : Rt) (rt27 : Rt) (arg2 : Val) (m2 : Val) (arg0 : Val) (m5 : Val) (arg3 : Val) (call7 : Val) (call9 : Val) (m12 : Val) (arg1 : Val) (arg4 : Val) (res14 : Val) (arg5 : Val) (arg6 : Val) (call16 : Val) (m19 : Val) (m22 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_list_L385_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (m2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_format_block_start" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [.str "[", arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_format_items" (m12)) →
    (ConcreteBinOp2 (rt10) 0 (arg4) (Val.int 1) (res14)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1, arg2, arg3, res14, arg5, arg6])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (arg2) "write" (m19)) →
    (ConcreteMethodRead (rt17) (arg0) "_format_block_end" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [.str "]", arg3])) ([]) (rt17) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt8 rt10 rt17 rt25 rt27 arg2 m2 arg0 m5 arg3 call7 call9 m12 arg1 arg4 res14 arg5 arg6 call16 m19 m22 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hgm_8 hcall_0 hp_12 hcall_1 hp_16 hgm_17 hbo_18 hcall_2 hp_22 hgm_23 hgm_24 hcall_3 hp_28 hcall_4 hp_32
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt11 := rt10
  let rt15 := rt11
  let rt18 := rt17
  let rt21 := rt18
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_list_L385_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt8 rt10 rt11 rt15 rt17 rt18 rt21 rt25 rt27 arg2 m2 .null arg0 m5 .null arg3 call7 call9 m12 .null arg1 arg4 res14 arg5 arg6 call16 m19 .null m22 .null call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt18 : Rt) (rt22 : Rt) (rt27 : Rt) (arg2 : Val) (m2 : Val) (call4 : Val) (arg0 : Val) (m7 : Val) (arg1 : Val) (m10 : Val) (call12 : Val) (m15 : Val) (arg3 : Val) (call17 : Val) (arg4 : Val) (res19 : Val) (arg5 : Val) (arg6 : Val) (call21 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_mappingproxy_L521_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "mappingproxy("])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_format_child" (m7)) →
    (ConcreteMethodRead (rt5) (arg1) "copy" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (arg0) "_child_indent" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg3, Val.int 13])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteBinOp2 (rt18) 0 (arg4) (Val.int 1) (res19)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [call12, arg2, call17, res19, arg5, arg6, Val.int 13])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteMethodRead (rt22) (arg2) "write" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str ")"])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt5 rt13 rt18 rt22 rt27 arg2 m2 call4 arg0 m7 arg1 m10 call12 m15 arg3 call17 arg4 res19 arg5 arg6 call21 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hcall_0 hp_11 hgm_12 hgm_13 hcall_1 hp_17 hgm_18 hcall_2 hp_22 hbo_23 hcall_3 hp_27 hgm_28 hcall_4 hp_32
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt14 := rt13
  let rt20 := rt18
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_mappingproxy_L521_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt13 rt14 rt18 rt20 rt22 rt23 rt27 arg2 m2 .null call4 arg0 m7 .null arg1 m10 .null call12 m15 .null arg3 call17 arg4 res19 arg5 arg6 call21 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt13 : Rt) (rt15 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (m8 : Val) (g10 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_ordered_dict_L321_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteMethodRead (rt4) (arg2) "write" (m8)) →
    (ConcreteGlobalRead (rt4) f "repr" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) (rt4) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt4 rt13 rt15 g1 arg1 call3 arg2 m8 g10 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hlg_9 hcall_1 hp_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt7
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_ordered_dict_L321_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt15 g1 arg1 call3 arg2 m8 .null g10 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt13 : Rt) (rt15 : Rt) (k_5 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (m8 : Val) (g10 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_set_L405_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteMethodRead (rt4) (arg2) "write" (m8)) →
    (ConcreteGlobalRead (rt4) f "repr" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) (rt4) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt4 rt13 rt15 k_5 g1 arg1 call3 arg2 m8 g10 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hlg_9 hcall_1 hp_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt7
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_set_L405_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt15 k_5 g1 arg1 call3 arg2 m8 .null g10 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt23 : Rt) (rt33 : Rt) (rt35 : Rt) (rt40 : Rt) (rt52 : Rt) (rt54 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (a8 : Val) (arg0 : Val) (a10 : Val) (arg3 : Val) (a14 : Val) (res15 : Val) (a18 : Val) (m20 : Val) (call22 : Val) (arg2 : Val) (m25 : Val) (m28 : Val) (res30 : Val) (call32 : Val) (call34 : Val) (m37 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (call39 : Val) (m42 : Val) (m45 : Val) (a48 : Val) (res49 : Val) (call51 : Val) (call53 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_simplenamespace_L536_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "_types" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "SimpleNamespace" (a8)) →
    (((((if pyIs (rt4) (call3) (a8) then 1 else 0) ^^^ 0) != 0)) = true) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "_expand" (a10)) →
    (ConcreteTruthy (rt4) (a10) true) →
    (ConcreteAttrRead2 (rt4) (arg0) "_indent_per_level" (a14)) →
    (ConcreteBinOp2 (rt4) 13 (arg3) (a14) (res15)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg1) "__dict__" (a18)) →
    (ConcreteMethodRead (rt4) (a18) "items" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt4) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt23) (arg2) "write" (m25)) →
    (ConcreteMethodRead (rt23) (arg0) "_format_block_start" (m28)) →
    (ConcreteBinOp2 (rt23) 0 (.str "namespace") (.str "(") (res30)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [res30, res15])) ([]) (rt23) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [call32])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteMethodRead (rt35) (arg0) "_format_namespace_items" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [call22, arg2, res15, arg4, arg5, arg6])) ([]) (rt35) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteMethodRead (rt40) (arg2) "write" (m42)) →
    (ConcreteMethodRead (rt40) (arg0) "_format_block_end" (m45)) →
    (ConcreteAttrRead2 (rt40) (arg0) "_indent_per_level" (a48)) →
    (ConcreteBinOp2 (rt40) 10 (res15) (a48) (res49)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [.str ")", res49])) ([]) (rt40) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [call51])) ([]) (rt52) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 58) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt4 rt23 rt33 rt35 rt40 rt52 rt54 g1 arg1 call3 g5 a8 arg0 a10 arg3 a14 res15 a18 m20 call22 arg2 m25 m28 res30 call32 call34 m37 arg4 arg5 arg6 call39 m42 m45 a48 res49 call51 call53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hcall_0 hp_11 hlg_12 hga_13 hp_14 hp_15 hga_16 htr_17 hga_18 hbo_19 hp_20 hga_21 hgm_22 hcall_1 hp_26 hp_27 hgm_28 hgm_29 hbo_30 hcall_2 hp_34 hcall_3 hp_38 hgm_39 hcall_4 hp_43 hgm_44 hgm_45 hga_46 hbo_47 hcall_5 hp_51 hcall_6 hp_55
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt19 := rt17
  let rt24 := rt23
  let rt27 := rt24
  let rt31 := rt27
  let rt36 := rt35
  let rt41 := rt40
  let rt44 := rt41
  let rt47 := rt44
  let rt50 := rt47
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_simplenamespace_L536_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt12 rt13 rt16 rt17 rt19 rt23 rt24 rt27 rt31 rt33 rt35 rt36 rt40 rt41 rt44 rt47 rt50 rt52 rt54 g1 arg1 call3 g5 a8 arg0 a10 arg3 a14 res15 a18 m20 .null call22 arg2 m25 .null m28 .null res30 call32 call34 m37 .null arg4 arg5 arg6 call39 m42 .null m45 .null a48 res49 call51 call53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_26 hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_47) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_51 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_55

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt14 : Rt) (arg2 : Val) (a2 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (g9 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_str_L426_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (a2)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "repr" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt6 rt12 rt14 arg2 a2 g3 arg1 call5 g9 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hcall_1 hp_14 hcall_2 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_str_L426_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt14 arg2 a2 g3 arg1 call5 g9 call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt26 : Rt) (rt28 : Rt) (rt33 : Rt) (rt45 : Rt) (rt47 : Rt) (arg1 : Val) (a2 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (arg3 : Val) (a10 : Val) (res11 : Val) (a14 : Val) (a16 : Val) (arg2 : Val) (m18 : Val) (m21 : Val) (res23 : Val) (call25 : Val) (call27 : Val) (m30 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (call32 : Val) (m35 : Val) (m38 : Val) (a41 : Val) (res42 : Val) (call44 : Val) (call46 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_template_L763_code)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_expand" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_indent_per_level" (a10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (arg3) (a10) (res11)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "strings" (a14)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }) (arg1) "interpolations" (a16)) →
    (8 < f.fast.size) →
    (ConcreteMethodRead ({ { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) } with heap := ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) }).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.size] : List Val).toArray) }) (arg2) "write" (m18)) →
    (ConcreteMethodRead ({ { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) } with heap := ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) }).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.size] : List Val).toArray) }) (arg0) "_format_block_start" (m21)) →
    (ConcreteBinOp2 ({ { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) } with heap := ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) }).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.size] : List Val).toArray) }) 0 (a4) (.str "(") (res23)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [res23, res11])) ([]) ({ { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) } with heap := ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) }).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.size] : List Val).toArray) }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [call25])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteMethodRead (rt28) (arg0) "_format_namespace_items" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [.ref ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) }).heap.size, arg2, res11, arg4, arg5, arg6])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteMethodRead (rt33) (arg2) "write" (m35)) →
    (ConcreteMethodRead (rt33) (arg0) "_format_block_end" (m38)) →
    (ConcreteAttrRead2 (rt33) (arg0) "_indent_per_level" (a41)) →
    (ConcreteBinOp2 (rt33) 10 (res11) (a41) (res42)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [.str ")", res42])) ([]) (rt33) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [call44])) ([]) (rt45) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 56) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt26 rt28 rt33 rt45 rt47 arg1 a2 a4 arg0 a6 arg3 a10 res11 a14 a16 arg2 m18 m21 res23 call25 call27 m30 arg4 arg5 arg6 call32 m35 m38 a41 res42 call44 call46 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hga_7 hga_8 hp_9 hga_10 htr_11 hga_12 hbo_13 hp_14 hga_15 hga_16 hp_17 hgm_18 hgm_19 hbo_20 hcall_0 hp_24 hcall_1 hp_28 hgm_29 hcall_2 hp_33 hgm_34 hgm_35 hga_36 hbo_37 hcall_3 hp_41 hcall_4 hp_45
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := { rt13 with heap := (rt13).heap.push (.tuple ([.str "strings", a14] : List Val).toArray) }
  let rt17 := { { rt15 with heap := (rt15).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) } with heap := ({ rt15 with heap := (rt15).heap.push (.tuple ([.str "interpolations", a16] : List Val).toArray) }).heap.push (.tuple ([.ref (rt13).heap.size, .ref (rt15).heap.size] : List Val).toArray) }
  let rt20 := rt17
  let rt24 := rt20
  let rt29 := rt28
  let rt34 := rt33
  let rt37 := rt34
  let rt40 := rt37
  let rt43 := rt40
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_template_L763_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt9 rt12 rt13 rt15 rt17 rt20 rt24 rt26 rt28 rt29 rt33 rt34 rt37 rt40 rt43 rt45 rt47 arg1 a2 a4 arg0 a6 arg3 a10 res11 a14 a16 arg2 m18 .null m21 .null res23 call25 call27 m30 .null arg4 arg5 arg6 call32 m35 .null m38 .null a41 res42 call44 call46
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_24 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_41 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_45

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt14 : Rt) (rt23 : Rt) (rt27 : Rt) (rt35 : Rt) (rt37 : Rt) (arg2 : Val) (m2 : Val) (arg0 : Val) (m5 : Val) (arg3 : Val) (call7 : Val) (call9 : Val) (g11 : Val) (arg1 : Val) (call13 : Val) (m18 : Val) (arg4 : Val) (g20 : Val) (call22 : Val) (res24 : Val) (arg5 : Val) (arg6 : Val) (call26 : Val) (m29 : Val) (m32 : Val) (call34 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_tuple_L393_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "write" (m2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_format_block_start" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [.str "(", arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "len" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteCompare 88 (call13) (Val.int 1) (.bool false)) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt14) (arg0) "_format_items" (m18)) →
    (ConcreteGlobalRead (rt14) f "len" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [.str ")"])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteBinOp2 (rt23) 0 (arg4) (call22) (res24)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg1, arg2, arg3, res24, arg5, arg6])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (arg2) "write" (m29)) →
    (ConcreteMethodRead (rt27) (arg0) "_format_block_end" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [.str ")", arg3])) ([]) (rt27) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [call34])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt8 rt10 rt14 rt23 rt27 rt35 rt37 arg2 m2 arg0 m5 arg3 call7 call9 g11 arg1 call13 m18 arg4 g20 call22 res24 arg5 arg6 call26 m29 m32 call34 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hgm_7 hgm_8 hcall_0 hp_12 hcall_1 hp_16 hlg_17 hcall_2 hp_21 hcm_22 hp_23 hgm_24 hlg_25 hcall_3 hp_29 hbo_30 hcall_4 hp_34 hgm_35 hgm_36 hcall_5 hp_40 hcall_6 hp_44
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt12 := rt10
  let rt15 := rt14
  let rt17 := rt15
  let rt21 := rt17
  let rt25 := rt23
  let rt28 := rt27
  let rt31 := rt28
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__pprint_tuple_L393_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt8 rt10 rt12 rt14 rt15 rt17 rt21 rt23 rt25 rt27 rt28 rt31 rt35 rt37 arg2 m2 .null arg0 m5 .null arg3 call7 call9 g11 arg1 call13 m18 .null arg4 g20 call22 res24 arg5 arg6 call26 m29 .null m32 .null call34 call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__repr_L649_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "format" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__repr_L649_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__write_indent_padding_L256_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_expand" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_indent_per_level" (a6)) →
    (ConcreteCompare 148 (a6) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P f rt arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_pprint_py_PrettyPrinter__write_indent_padding_L256_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt26 : Rt) (rt30 : Rt) (rt37 : Rt) (arg0 : Val) (a2 : Val) (call3 : Val) (res5 : Val) (res7 : Val) (res9 : Val) (a12 : Val) (res13 : Val) (a16 : Val) (res17 : Val) (arg2 : Val) (a22 : Val) (res23 : Val) (arg1 : Val) (call25 : Val) (call29 : Val) (res31 : Val) (res33 : Val) (res35 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_L192_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "timer" (a2)) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 26 (call3) (Val.int 0) (res5)) →
    (ConcreteBinOp2 (rt4) 26 (call3) (Val.int 1) (res7)) →
    (ConcreteBinOp2 (rt4) 0 (res5) (res7) (res9)) →
    (ConcreteAttrRead2 (rt4) (arg0) "t" (a12)) →
    (ConcreteBinOp2 (rt4) 10 (res9) (a12) (res13)) →
    (ConcreteAttrRead2 (rt4) (arg0) "bias" (a16)) →
    (ConcreteBinOp2 (rt4) 10 (res13) (a16) (res17)) →
    (5 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (.str "c_call") (.bool false)) →
    (ConcreteAttrRead2 (rt4) (arg0) "dispatch" (a22)) →
    (ConcreteBinOp2 (rt4) 26 (a22) (arg2) (res23)) →
    (ConcreteExtCall2 ext (res23) ((withSelf (.null) [arg0, arg1, res17])) ([]) (rt4) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteTruthy (rt26) (call25) true) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt30) 26 (call29) (Val.int 0) (res31)) →
    (ConcreteBinOp2 (rt30) 26 (call29) (Val.int 1) (res33)) →
    (ConcreteBinOp2 (rt30) 0 (res31) (res33) (res35)) →
    (ConcreteAttrWrite (rt30) (rt37) (arg0) "t" (res35)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt4 rt26 rt30 rt37 arg0 a2 call3 res5 res7 res9 a12 res13 a16 res17 arg2 a22 res23 arg1 call25 call29 res31 res33 res35 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hcall_0 hp_8 hp_9 hbo_10 hbo_11 hbo_12 hga_13 hbo_14 hga_15 hbo_16 hp_17 hcm_18 hga_19 hbo_20 hcall_1 hp_24 htr_25 hcall_2 hp_29 hp_30 hbo_31 hbo_32 hbo_33 hsa_34
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt21 := rt19
  let rt24 := rt21
  let rt28 := rt26
  let rt32 := rt30
  let rt34 := rt32
  let rt36 := rt34
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_L192_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt11 rt14 rt15 rt18 rt19 rt21 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt37 arg0 a2 call3 res5 res7 res9 a12 res13 a16 res17 arg2 a22 res23 arg1 call25 call29 res31 res33 res35
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt20 : Rt) (rt24 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (call3 : Val) (a6 : Val) (res7 : Val) (a10 : Val) (res11 : Val) (arg2 : Val) (a16 : Val) (res17 : Val) (arg1 : Val) (call19 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_i_L210_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "timer" (a2)) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (arg0) "t" (a6)) →
    (ConcreteBinOp2 (rt4) 10 (call3) (a6) (res7)) →
    (ConcreteAttrRead2 (rt4) (arg0) "bias" (a10)) →
    (ConcreteBinOp2 (rt4) 10 (res7) (a10) (res11)) →
    (5 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (.str "c_call") (.bool false)) →
    (ConcreteAttrRead2 (rt4) (arg0) "dispatch" (a16)) →
    (ConcreteBinOp2 (rt4) 26 (a16) (arg2) (res17)) →
    (ConcreteExtCall2 ext (res17) ((withSelf (.null) [arg0, arg1, res11])) ([]) (rt4) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) true) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "t" (call23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt4 rt20 rt24 rt25 arg0 a2 call3 a6 res7 a10 res11 arg2 a16 res17 arg1 call19 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hcall_0 hp_8 hga_9 hbo_10 hga_11 hbo_12 hp_13 hcm_14 hga_15 hbo_16 hcall_1 hp_20 htr_21 hcall_2 hp_25 hsa_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_i_L210_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt15 rt18 rt20 rt22 rt24 rt25 arg0 a2 call3 a6 res7 a10 res11 arg2 a16 res17 arg1 call19 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt20 : Rt) (rt24 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (call3 : Val) (a6 : Val) (res7 : Val) (a10 : Val) (res11 : Val) (arg2 : Val) (a16 : Val) (res17 : Val) (arg1 : Val) (call19 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_l_L239_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get_time" (a2)) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (arg0) "t" (a6)) →
    (ConcreteBinOp2 (rt4) 10 (call3) (a6) (res7)) →
    (ConcreteAttrRead2 (rt4) (arg0) "bias" (a10)) →
    (ConcreteBinOp2 (rt4) 10 (res7) (a10) (res11)) →
    (5 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (.str "c_call") (.bool false)) →
    (ConcreteAttrRead2 (rt4) (arg0) "dispatch" (a16)) →
    (ConcreteBinOp2 (rt4) 26 (a16) (arg2) (res17)) →
    (ConcreteExtCall2 ext (res17) ((withSelf (.null) [arg0, arg1, res11])) ([]) (rt4) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) true) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "t" (call23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt4 rt20 rt24 rt25 arg0 a2 call3 a6 res7 a10 res11 arg2 a16 res17 arg1 call19 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hcall_0 hp_8 hga_9 hbo_10 hga_11 hbo_12 hp_13 hcm_14 hga_15 hbo_16 hcall_1 hp_20 htr_21 hcall_2 hp_25 hsa_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_l_L239_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt15 rt18 rt20 rt22 rt24 rt25 arg0 a2 call3 a6 res7 a10 res11 arg2 a16 res17 arg1 call19 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt22 : Rt) (rt26 : Rt) (rt29 : Rt) (arg0 : Val) (a2 : Val) (call3 : Val) (res5 : Val) (a8 : Val) (res9 : Val) (a12 : Val) (res13 : Val) (arg2 : Val) (a18 : Val) (res19 : Val) (arg1 : Val) (call21 : Val) (call25 : Val) (res27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_mac_L225_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "timer" (a2)) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteBinOp2 (rt4) 11 (call3) (.float (UInt64.ofNat 4633641066610819072)) (res5)) →
    (ConcreteAttrRead2 (rt4) (arg0) "t" (a8)) →
    (ConcreteBinOp2 (rt4) 10 (res5) (a8) (res9)) →
    (ConcreteAttrRead2 (rt4) (arg0) "bias" (a12)) →
    (ConcreteBinOp2 (rt4) 10 (res9) (a12) (res13)) →
    (5 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (.str "c_call") (.bool false)) →
    (ConcreteAttrRead2 (rt4) (arg0) "dispatch" (a18)) →
    (ConcreteBinOp2 (rt4) 26 (a18) (arg2) (res19)) →
    (ConcreteExtCall2 ext (res19) ((withSelf (.null) [arg0, arg1, res13])) ([]) (rt4) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) true) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteBinOp2 (rt26) 11 (call25) (.float (UInt64.ofNat 4633641066610819072)) (res27)) →
    (ConcreteAttrWrite (rt26) (rt29) (arg0) "t" (res27)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt4 rt22 rt26 rt29 arg0 a2 call3 res5 a8 res9 a12 res13 arg2 a18 res19 arg1 call21 call25 res27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hcall_0 hp_8 hbo_9 hga_10 hbo_11 hga_12 hbo_13 hp_14 hcm_15 hga_16 hbo_17 hcall_1 hp_21 htr_22 hcall_2 hp_26 hbo_27 hsa_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt17 := rt15
  let rt20 := rt17
  let rt24 := rt22
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py_Profile_trace_dispatch_mac_L225_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt11 rt14 rt15 rt17 rt20 rt22 rt24 rt26 rt28 rt29 arg0 a2 call3 res5 a8 res9 a12 res13 arg2 a18 res19 arg1 call21 call25 res27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (call9 : Val) (m12 : Val) (arg2 : Val) (arg3 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py__Utils_run_L60_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "profiler" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "run" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_show" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call4, arg2, arg3])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt5 rt10 rt15 arg0 m2 call4 m7 arg1 call9 m12 arg2 arg3 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hgm_10 hcall_1 hp_14 hgm_15 hcall_2 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22av.w22av_Lib_profile_py__Utils_run_L60_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 arg0 m2 .null call4 m7 .null arg1 call9 m12 .null arg2 arg3 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_1 : Val) (k_11 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile__calibrate_inner_L499_code k_0 k_1 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 k_0 k_1 k_11 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile__calibrate_inner_L499_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_1 k_11 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (arg2 : Val) (arg1 : Val) (a4 : Val) (a7 : Val) (mp10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_c_call_L288_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "c_func_name" (a2)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "", Val.int 0, a2] : List Val).toArray) }) (arg0) "cur" (a4)) →
    (ConcreteAttrWrite ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "", Val.int 0, a2] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "", Val.int 0, a2] : List Val).toArray) }).heap.push (.tuple ([arg2, Val.int 0, Val.int 0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg1, a4] : List Val).toArray) }) (rt5) (arg0) "cur" (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "", Val.int 0, a2] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrRead2 (rt5) (arg0) "timings" (a7)) →
    (4 < f.fast.size) →
    (ConcreteContains (rt5) (a7) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) false) →
    (mkDict (rt5) = .ok mp10 rt11) →
    (ConcreteSetItem ({ rt11 with heap := (rt11).heap.push (.tuple ([Val.int 0, Val.int 0, Val.int 0, Val.int 0, mp10] : List Val).toArray) }) (rt13) (a7) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.ref (rt11).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 33) f none rt = .ok (Val.int 1) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt5 rt11 rt13 arg0 a2 arg2 arg1 a4 a7 mp10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5 hsa_6 hga_7 hp_8 hct_9 hp_10 hsi_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := { rt1 with heap := (rt1).heap.push (.tuple ([.str "", Val.int 0, a2] : List Val).toArray) }
  let rt6 := rt5
  let rt9 := rt6
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_c_call_L288_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt6 rt9 rt11 rt12 rt13 arg0 a2 arg2 arg1 a4 a7 mp10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_9) hp_10 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_12)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt15 : Rt) (rt21 : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a6 : Val) (a8 : Val) (a10 : Val) (a12 : Val) (arg2 : Val) (a14 : Val) (a17 : Val) (mp20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_call_L266_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "cur" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "f_code" (a6)) →
    (9 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "co_filename" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "co_firstlineno" (a10)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "co_name" (a12)) →
    (10 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a10, a12] : List Val).toArray) }) (arg0) "cur" (a14)) →
    (ConcreteAttrWrite ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a10, a12] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a10, a12] : List Val).toArray) }).heap.push (.tuple ([arg2, Val.int 0, Val.int 0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg1, a14] : List Val).toArray) }) (rt15) (arg0) "cur" (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a8, a10, a12] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrRead2 (rt15) (arg0) "timings" (a17)) →
    (11 < f.fast.size) →
    (ConcreteContains (rt15) (a17) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) false) →
    (mkDict (rt15) = .ok mp20 rt21) →
    (ConcreteSetItem ({ rt21 with heap := (rt21).heap.push (.tuple ([Val.int 0, Val.int 0, Val.int 0, Val.int 0, mp20] : List Val).toArray) }) (rt23) (a17) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.ref (rt21).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 42) f none rt = .ok (Val.int 1) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt15 rt21 rt23 arg0 a2 arg1 a6 a8 a10 a12 arg2 a14 a17 mp20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hga_5 hp_6 hga_7 hga_8 hga_9 hp_10 hga_11 hsa_12 hga_13 hp_14 hct_15 hp_16 hsi_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := { rt11 with heap := (rt11).heap.push (.tuple ([a8, a10, a12] : List Val).toArray) }
  let rt16 := rt15
  let rt19 := rt16
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_call_L266_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt19 rt21 rt22 rt23 arg0 a2 arg1 a6 a8 a10 a12 arg2 a14 a17 mp20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_15) hp_16 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_18)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard167_bridge_count : Nat := 75
def shard167_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard167_bridge_thm : shard167_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-167"
    pyFile := "Lib/pkgutil.py"
    pyFns := ["libBridgesExt_shard_167"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (59 ok, 16 err; 21 pure, 54 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt167.lean"
    status := .proven
    prop := ``shard167_bridge_spec
    thm := some ``shard167_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt167
