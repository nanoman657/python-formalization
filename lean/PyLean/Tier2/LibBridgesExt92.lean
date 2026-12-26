import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17b
import PyLean.Bytecode.Wave17ba
import PyLean.Bytecode.Wave17bb
import PyLean.Bytecode.Wave17bc
import PyLean.Bytecode.Wave17bd

/-!
PyLean.Tier2.LibBridgesExt92 — Auto-generated ConcreteBridgeExt2 Shards (Shard 92, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt92

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ParsingError___init___code)) →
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
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ParsingError___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt13 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val) (a9 : Val) (fmt10 : Val) (res14 : Val) (cv12 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ParsingError_append_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "errors" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "append" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "message" (a9)) →
    (ConcreteExtFormat ext (arg1) (.str "2d") (rt7) (rt11) (fmt10)) →
    (ConcreteExtRepr ext (arg2) (rt11) (rt13) (.str cv12)) →
    (ConcreteBinOp2 (rt13) 13 (a9) (.str (String.join (([Val.str "\n\t[line ", fmt10, Val.str "]: ", Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))) (res14)) →
    (ConcreteAttrWrite (rt13) (rt16) (arg0) "message" (res14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt7 rt11 rt13 rt16 arg0 a2 m4 arg1 arg2 call6 a9 fmt10 res14 cv12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hga_9 hfm_10 hrp_11 hbo_12 hsa_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ParsingError_append_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt13 rt15 rt16 arg0 a2 m4 .null arg1 arg2 call6 a9 fmt10 res14 cv12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_10) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (k_5 : Val) (k_6 : Val) (arg2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser___init___code k_2 k_3 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_dict" (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_2 k_3 k_5 k_6 arg2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 k_5 k_6 arg2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser__validate_key_contents_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser__validate_key_contents_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser_popitem_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "sections" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser_popitem_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser_remove_option_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser_remove_option_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser_remove_section_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_sections" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_RawConfigParser_remove_section_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_SectionProxy___init___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_parser" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 k_2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_SectionProxy___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt9 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g3 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_getopt_py_GetoptError___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "msg" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "opt" (arg2)) →
    (ConcreteGlobalRead (rt2) f "Exception" (g3)) →
    (ConcreteMethodRead (rt2) (g3) "__init__" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt2) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt1 rt2 rt9 arg1 arg0 arg2 g3 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hlg_5 hgm_6 hcall_0 hp_10
  let rt4 := rt2
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_getopt_py_GetoptError___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt9 arg1 arg0 arg2 g3 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (a17 : Val) (a19 : Val) (call20 : Val) (arg2 : Val) (a26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_shlex_py_shlex_push_source_code)) →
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
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead2 (rt6) (arg0) "filestack" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "appendleft" (m12)) →
    (ConcreteAttrRead2 (rt6) (arg0) "infile" (a15)) →
    (ConcreteAttrRead2 (rt6) (arg0) "instream" (a17)) →
    (ConcreteAttrRead2 (rt6) (arg0) "lineno" (a19)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.ref (rt6).heap.size])) ([]) ({ rt6 with heap := (rt6).heap.push (.tuple ([a15, a17, a19] : List Val).toArray) }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "infile" (arg2)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "instream" (arg1)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "lineno" (Val.int 1)) →
    (ConcreteAttrRead2 (rt24) (arg0) "debug" (a26)) →
    (ConcreteTruthy (rt24) (a26) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt21 rt22 rt23 rt24 g1 arg1 g3 call5 arg0 a10 m12 a15 a17 a19 call20 arg2 a26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hga_10 hgm_11 hga_12 hga_13 hga_14 hcall_1 hp_18 hsa_19 hsa_20 hsa_21 hga_22 htr_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt25 := rt24
  let rt28 := rt25
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_shlex_py_shlex_push_source_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt14 rt16 rt18 rt21 rt22 rt23 rt24 rt25 rt28 g1 arg1 g3 call5 arg0 a10 m12 .null a15 a17 a19 call20 arg2 a26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt16 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (g4 : Val) (a7 : Val) (call8 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_dom_pulldom_py_DOMEventStream___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "stream" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "parser" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "bufsize" (arg3)) →
    (ConcreteGlobalRead (rt3) f "hasattr" (g4)) →
    (ConcreteAttrRead2 (rt3) (arg0) "parser" (a7)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [a7, .str "feed"])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (ConcreteMethodRead (rt9) (arg0) "reset" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 rt16 arg1 arg0 arg2 arg3 g4 a7 call8 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6 hlg_7 hga_8 hcall_0 hp_12 htr_13 hgm_14 hcall_1 hp_18
  let rt5 := rt3
  let rt6 := rt5
  let rt11 := rt9
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_dom_pulldom_py_DOMEventStream___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt11 rt12 rt16 arg1 arg0 arg2 arg3 g4 a7 call8 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_dom_pulldom_py_PullDOM_endDocument_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "END_DOCUMENT" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "document" (a4)) →
    (ConcreteAttrRead2 ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, a4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, a4] : List Val).toArray) }).heap.push (.list ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .none] : List Val).toArray) }) (arg0) "lastEvent" (a6)) →
    (ConcreteSetItem ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, a4] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, a4] : List Val).toArray) }).heap.push (.list ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .none] : List Val).toArray) }) (rt7) (a6) (Val.int 1) (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g1, a4] : List Val).toArray) }).heap.size)) →
    (ConcreteMethodRead (rt7) (arg0) "pop" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt7 rt12 g1 arg0 a4 a6 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hsi_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := { { rt3 with heap := (rt3).heap.push (.tuple ([g1, a4] : List Val).toArray) } with heap := ({ rt3 with heap := (rt3).heap.push (.tuple ([g1, a4] : List Val).toArray) }).heap.push (.list ([.ref (rt3).heap.size, .none] : List Val).toArray) }
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_dom_pulldom_py_PullDOM_endDocument_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt8 rt12 g1 arg0 a4 a6 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (rt10 : Rt) (rt16 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (call9 : Val) (arg1 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_dom_pulldom_py_parseString_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "io" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "StringIO" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [arg0])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt10) (arg1) true) →
    (ConcreteGlobalRead (rt10) f "DOMEventStream" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call9, arg1, call7])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt2 rt4 rt8 rt10 rt16 k_1 mod1 impv3 g5 arg0 call7 call9 arg1 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hlg_6 hcall_0 hp_10 hp_11 hcall_1 hp_15 hp_16 htr_17 hlg_18 hcall_2 hp_22
  let rt6 := rt4
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_dom_pulldom_py_parseString_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 k_1 mod1 impv3 g5 arg0 call7 call9 arg1 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_C14NWriterTarget__resolve_prefix_name_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_C14NWriterTarget__resolve_prefix_name_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_ElementTree___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg1 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_root" (arg1)) →
    (ConcreteTruthy (rt1) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt1 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 htr_5
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_ElementTree___init___wp.2.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_11 : Val) (k_12 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_ElementTree_write_code k_11 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_root" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 k_11 k_12 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_ElementTree_write_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_11 k_12 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt10 : Rt) (rt19 : Rt) (k_0 : Val) (k_1 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (arg2 : Val) (arg1 : Val) (a12 : Val) (m14 : Val) (a17 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_XMLPullParser___init___code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "collections" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "deque" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_events_queue" (call5)) →
    (ConcreteTruthy (rt7) (arg2) true) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_parser" (arg2)) →
    (arg1 ≠ .none) →
    (ConcreteAttrRead2 (rt10) (arg0) "_parser" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "_setevents" (m14)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_events_queue" (a17)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [a17, arg1])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt6 rt7 rt10 rt19 k_0 k_1 g1 a4 call5 arg0 arg2 arg1 a12 m14 a17 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hsa_9 htr_10 hsa_11 hp_12 hga_13 hgm_14 hga_15 hcall_1 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_XMLPullParser___init___wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt10 rt11 rt13 rt16 rt19 k_0 k_1 g1 a4 call5 arg0 arg2 arg1 a12 m14 .null a17 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py__serialize_text_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "itertext" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py__serialize_text_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_fromstringlist_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_fromstringlist_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg1 : Val) (arg3 : Val) (arg4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_indent_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (1 < f.fast.size) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.push (.cell (arg3)) }) with heap := ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.push (.cell (arg3)) }).heap.push (.cell (arg4)) }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 k_3 arg1 arg3 arg4 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlge_6
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_indent_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg1 arg3 arg4 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_6)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_register_namespace_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_etree_ElementTree_py_register_namespace_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (mp3 : Val) (mp6 : Val) (call9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax___init___py__create_parser_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "__import__" (g1)) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp3 rt4) →
    (mkDict (rt4) = .ok mp6 rt7) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, mp3, mp6, .ref (rt7).heap.size])) ([]) ({ rt7 with heap := (rt7).heap.push (.list ([.str "create_parser"] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt10) (call9) "create_parser" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 rt7 rt10 rt15 g1 arg0 mp3 mp6 call9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hp_4 hcall_0 hp_9 hp_10 hgm_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax___init___py__create_parser_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt10 rt11 rt15 g1 arg0 mp3 mp6 call9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (fun e => concrete_dictFromItems_nil e _ _) hp_4 (fun e => concrete_dictFromItems_nil e _ _) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax___init___py_make_parser_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax___init___py_make_parser_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt16 : Rt) (rt19 : Rt) (rt21 : Rt) (rt23 : Rt) (rt28 : Rt) (rt29 : Rt) (rt30 : Rt) (rt31 : Rt) (rt32 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g10 : Val) (arg1 : Val) (arg2 : Val) (call12 : Val) (a15 : Val) (a18 : Val) (mp20 : Val) (a25 : Val) (res26 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_saxutils_py_XMLGenerator___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "handler" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "ContentHandler" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "__init__" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "_gettextwriter" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1, arg2])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt13) (call12) "write" (a15)) →
    (ConcreteAttrWrite (rt13) (rt16) (arg0) "_write" (a15)) →
    (ConcreteAttrRead2 (rt16) (call12) "flush" (a18)) →
    (ConcreteAttrWrite (rt16) (rt19) (arg0) "_flush" (a18)) →
    (mkDict (rt19) = .ok mp20 rt21) →
    (ConcreteAttrWrite ({ rt21 with heap := (rt21).heap.push (.list ([mp20] : List Val).toArray) }) (rt23) (arg0) "_ns_contexts" (.ref (rt21).heap.size)) →
    (ConcreteAttrRead2 (rt23) (arg0) "_ns_contexts" (a25)) →
    (ConcreteBinOp2 (rt23) 26 (a25) (.int (-1)) (res26)) →
    (ConcreteAttrWrite (rt23) (rt28) (arg0) "_current_context" (res26)) →
    (ConcreteAttrWrite ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) (rt29) (arg0) "_undeclared_ns_maps" (.ref (rt28).heap.size)) →
    (ConcreteAttrWrite (rt29) (rt30) (arg0) "_encoding" (arg2)) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "_short_empty_elements" (arg3)) →
    (ConcreteAttrWrite (rt31) (rt32) (arg0) "_pending_start_element" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt9 rt13 rt16 rt19 rt21 rt23 rt28 rt29 rt30 rt31 rt32 g1 a4 m6 arg0 call8 g10 arg1 arg2 call12 a15 a18 mp20 a25 res26 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hgm_6 hcall_0 hp_10 hlg_11 hcall_1 hp_15 hp_16 hga_17 hsa_18 hga_19 hsa_20 hp_21 hsa_23 hga_24 hbo_25 hsa_26 hsa_27 hsa_28 hsa_29 hsa_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt14 := rt13
  let rt17 := rt16
  let rt22 := rt21
  let rt24 := rt23
  let rt27 := rt24
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_saxutils_py_XMLGenerator___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt16 rt17 rt19 rt21 rt22 rt23 rt24 rt27 rt28 rt29 rt30 rt31 rt32 g1 a4 m6 .null arg0 call8 g10 arg1 arg2 call12 a15 a18 mp20 a25 res26 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) hp_21 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (arg0 : Val) (a2 : Val) (res3 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_saxutils_py_XMLGenerator_endPrefixMapping_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ns_contexts" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (.int (-1)) (res3)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_current_context" (res3)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_ns_contexts" (a7)) →
    (ConcreteDelItem (rt5) (rt8) (a7) (.int (-1))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt5 rt8 arg0 a2 res3 a7 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hsa_3 hga_4 hdi_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_saxutils_py_XMLGenerator_endPrefixMapping_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt6 rt8 arg0 a2 res3 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_delItem_of_del P HostExt2.empty ctx _ _ _ _ hdi_5)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_saxutils_py_XMLGenerator_startElement_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_finish_pending_start_element" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_saxutils_py_XMLGenerator_startElement_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getNameByQName_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_qnames" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getNameByQName_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getValueByQName_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_qnames" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getValueByQName_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (m5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_xmlreader_py_IncrementalParser___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_bufsize" (arg1)) →
    (ConcreteGlobalRead (rt1) f "XMLReader" (g2)) →
    (ConcreteMethodRead (rt1) (g2) "__init__" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [arg0])) ([]) (rt1) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt1 rt8 arg1 arg0 g2 m5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hgm_4 hcall_0 hp_8
  let rt3 := rt1
  let rt4 := rt3
  have hw := (PyLean.Bytecode.Wave17ba.w17ba_Lib_xml_sax_xmlreader_py_IncrementalParser___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 arg1 arg0 g2 m5 .null call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Binary___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "data" (.bytes [])) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Binary___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt26 : Rt) (k_1 : Val) (g1 : Val) (g5 : Val) (arg1 : Val) (m8 : Val) (call10 : Val) (call12 : Val) (arg0 : Val) (g15 : Val) (a18 : Val) (m20 : Val) (a23 : Val) (callkw25 : Val) (kw24 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_GzipDecodedResponse___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "gzip" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesIO" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "read" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "io" (call12)) →
    (ConcreteGlobalRead (rt14) f "gzip" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "GzipFile" (a18)) →
    (ConcreteMethodRead (rt14) (a18) "__init__" (m20)) →
    (ConcreteAttrRead2 (rt14) (arg0) "io" (a23)) →
    (kwNames (k_1) (rt14) = .ok kw24 (rt14)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [arg0, .str "rb", a23])) (kw24) (rt14) (rt26) (callkw25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt11 rt13 rt14 rt26 k_1 g1 g5 arg1 m8 call10 call12 arg0 g15 a18 m20 a23 callkw25 kw24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 htr_3 hlg_4 hgm_5 hcall_0 hp_9 hcall_1 hp_13 hsa_14 hlg_15 hga_16 hgm_17 hga_18 hp_19 hcall_2 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_GzipDecodedResponse___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt14 rt16 rt17 rt19 rt22 rt26 k_1 g1 g5 arg1 m8 .null call10 call12 arg0 g15 a18 m20 .null a23 callkw25 kw24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (mp1 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Marshaller___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "memo" (mp1)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "data" (.none)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "encoding" (arg1)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "allow_none" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 rt4 rt5 rt6 rt7 mp1 arg0 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_5 hsa_6 hsa_7 hsa_8
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Marshaller___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 rt5 rt6 rt7 mp1 arg0 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Marshaller_dump_array_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "id" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Marshaller_dump_array_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_MultiCall___call___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_MultiCall__call_list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_MultiCall___call___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g4 : Val) (arg3 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Transport___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_use_datetime" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_use_builtin_types" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_connection" (k_1)) →
    (ConcreteGlobalRead (rt3) f "list" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg3])) ([]) (rt3) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_headers" (call6)) →
    (ConcreteAttrWrite ({ rt8 with heap := (rt8).heap.push (.list ([] : List Val).toArray) }) (rt9) (arg0) "_extra_headers" (.ref (rt8).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt1 rt2 rt3 rt7 rt8 rt9 k_1 arg1 arg0 arg2 g4 arg3 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hsa_6 hlg_7 hcall_0 hp_11 hsa_12 hsa_13
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Transport___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt8 rt9 k_1 arg1 arg0 arg2 g4 arg3 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Transport_close_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_connection" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Transport_close_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Transport_make_connection_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_connection" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Transport_make_connection_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt12 : Rt) (rt15 : Rt) (rt16 : Rt) (arg0 : Val) (a9 : Val) (a11 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_type" (.none)) →
    (ConcreteAttrWrite ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_stack" (.ref (rt1).heap.size)) →
    (ConcreteAttrWrite ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "_marks" (.ref (rt2).heap.size)) →
    (ConcreteAttrWrite ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) (rt4) (arg0) "_data" (.ref (rt3).heap.size)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_value" (.bool false)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_methodname" (.none)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_encoding" (.str "utf-8")) →
    (ConcreteAttrRead2 (rt7) (arg0) "_stack" (a9)) →
    (ConcreteAttrRead2 (rt7) (a9) "append" (a11)) →
    (ConcreteAttrWrite (rt7) (rt12) (arg0) "append" (a11)) →
    (ConcreteTruthy (rt12) (arg2) true) →
    (ConcreteAttrWrite (rt12) (rt15) (arg0) "_use_datetime" (arg2)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_use_bytes" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 38) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt12 rt15 rt16 arg0 a9 a11 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hsa_5 hsa_6 hsa_7 hsa_8 hga_9 hga_10 hsa_11 htr_12 hsa_13 hsa_14
  let rt8 := rt7
  let rt10 := rt8
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt10 rt12 rt14 rt15 rt16 arg0 a9 a11 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller_close_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller_close_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller_end_fault_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_type" (.str "fault")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller_end_fault_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller_end_params_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_type" (.str "params")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_Unmarshaller_end_params_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_gzip_decode_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "gzip" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_gzip_decode_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt15 : Rt) (rt18 : Rt) (rt21 : Rt) (rt23 : Rt) (rt28 : Rt) (rt30 : Rt) (rt35 : Rt) (k_2 : Val) (g1 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (callkw14 : Val) (sm16 : Val) (sself17 : Val) (sm19 : Val) (sself20 : Val) (call22 : Val) (m25 : Val) (arg0 : Val) (call27 : Val) (call29 : Val) (m32 : Val) (call34 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_gzip_encode_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "gzip" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesIO" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "gzip" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "GzipFile" (a12)) →
    (kwNames (k_2) (rt8) = .ok kw13 (rt8)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [.str "wb", call7, Val.int 1])) (kw13) (rt8) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw14) (specialName 1) (rt15) (rt18) (some (sm16, sself17))) →
    (ConcreteExtLookupSpecial ext (callkw14) (specialName 0) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt23) (call22) "write" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [arg0])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm16) ((withSelf (sself17) [.none, .none, .none])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (call7) "getvalue" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call34) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt8 rt15 rt18 rt21 rt23 rt28 rt30 rt35 k_2 g1 g5 call7 g9 a12 callkw14 sm16 sself17 sm19 sself20 call22 m25 arg0 call27 call29 m32 call34 kw13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 htr_2 hlg_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hp_11 hcall_1 hp_15 hls_16 hls_17 hcall_2 hp_21 hp_22 hgm_23 hcall_3 hp_27 hcall_4 hp_31 hgm_32 hcall_5 hp_36
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt24 := rt23
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_client_py_gzip_encode_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt18 rt21 rt23 rt24 rt28 rt30 rt31 rt35 k_2 g1 g5 call7 g9 a12 callkw14 sm16 sself17 sm19 sself20 call22 m25 .null arg0 call27 call29 m32 .null call34 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_36

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt15 : Rt) (rt19 : Rt) (rt23 : Rt) (rt32 : Rt) (rt43 : Rt) (rt54 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (call8 : Val) (g10 : Val) (g12 : Val) (call14 : Val) (res16 : Val) (call18 : Val) (g20 : Val) (call22 : Val) (g24 : Val) (a27 : Val) (m29 : Val) (call31 : Val) (g33 : Val) (a36 : Val) (a38 : Val) (m40 : Val) (call42 : Val) (g44 : Val) (a47 : Val) (a49 : Val) (m51 : Val) (call53 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_CGIXMLRPCRequestHandler_handle_xmlrpc_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_marshaled_dispatch" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "print" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [.str "Content-Type: text/xml"])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "print" (g10)) →
    (ConcreteGlobalRead (rt9) f "len" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call4])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteBinOp2 (rt15) 6 (.str "Content-Length: %d") (call14) (res16)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [res16])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteGlobalRead (rt19) f "print" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [])) ([]) (rt19) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteGlobalRead (rt23) f "sys" (g24)) →
    (ConcreteAttrRead2 (rt23) (g24) "stdout" (a27)) →
    (ConcreteMethodRead (rt23) (a27) "flush" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [])) ([]) (rt23) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteGlobalRead (rt32) f "sys" (g33)) →
    (ConcreteAttrRead2 (rt32) (g33) "stdout" (a36)) →
    (ConcreteAttrRead2 (rt32) (a36) "buffer" (a38)) →
    (ConcreteMethodRead (rt32) (a38) "write" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [call4])) ([]) (rt32) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteGlobalRead (rt43) f "sys" (g44)) →
    (ConcreteAttrRead2 (rt43) (g44) "stdout" (a47)) →
    (ConcreteAttrRead2 (rt43) (a47) "buffer" (a49)) →
    (ConcreteMethodRead (rt43) (a49) "flush" (m51)) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [])) ([]) (rt43) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt5 rt9 rt15 rt19 rt23 rt32 rt43 rt54 arg0 m2 arg1 call4 g6 call8 g10 g12 call14 res16 call18 g20 call22 g24 a27 m29 call31 g33 a36 a38 m40 call42 g44 a47 a49 m51 call53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hlg_13 hlg_14 hcall_2 hp_18 hbo_19 hcall_3 hp_23 hlg_24 hcall_4 hp_28 hlg_29 hga_30 hgm_31 hcall_5 hp_35 hlg_36 hga_37 hga_38 hgm_39 hcall_6 hp_43 hlg_44 hga_45 hga_46 hgm_47 hcall_7 hp_51
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt11 := rt9
  let rt13 := rt11
  let rt17 := rt15
  let rt21 := rt19
  let rt25 := rt23
  let rt26 := rt25
  let rt28 := rt26
  let rt34 := rt32
  let rt35 := rt34
  let rt37 := rt35
  let rt39 := rt37
  let rt45 := rt43
  let rt46 := rt45
  let rt48 := rt46
  let rt50 := rt48
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_CGIXMLRPCRequestHandler_handle_xmlrpc_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt26 rt28 rt32 rt34 rt35 rt37 rt39 rt43 rt45 rt46 rt48 rt50 rt54 arg0 m2 .null arg1 call4 g6 call8 g10 g12 call14 res16 call18 g20 call22 g24 a27 m29 .null call31 g33 a36 a38 m40 .null call42 g44 a47 a49 m51 .null call53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_51

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (rt12 : Rt) (rt15 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (call6 : Val) (mp8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_MultiPathXMLRPCServer___init___code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SimpleXMLRPCServer" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (mkDict (rt7) = .ok mp8 rt9) →
    (ConcreteAttrWrite (rt9) (rt11) (arg0) "dispatchers" (mp8)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "allow_none" (arg4)) →
    (ConcreteTruthy (rt12) (arg5) true) →
    (ConcreteAttrWrite (rt12) (rt15) (arg0) "encoding" (arg5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 rt9 rt11 rt12 rt15 g1 m4 arg0 arg1 arg2 arg3 arg4 arg5 arg6 arg7 call6 mp8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hgm_9 hcall_0 hp_13 hp_14 hsa_16 hsa_17 htr_18 hsa_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt9
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_MultiPathXMLRPCServer___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt11 rt12 rt14 rt15 g1 m4 .null arg0 arg1 arg2 arg3 arg4 arg5 arg6 arg7 call6 mp8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt9 : Rt) (rt10 : Rt) (mp1 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "funcs" (mp1)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "instance" (.none)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "allow_none" (arg1)) →
    (ConcreteTruthy (rt6) (arg2) true) →
    (ConcreteAttrWrite (rt6) (rt9) (arg0) "encoding" (arg2)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "use_builtin_types" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 rt4 rt5 rt6 rt9 rt10 mp1 arg0 arg1 arg2 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_6 hsa_7 hsa_8 htr_9 hsa_10 hsa_11
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 rt5 rt6 rt8 rt9 rt10 mp1 arg0 arg1 arg2 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt15 : Rt) (rt24 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (a9 : Val) (g10 : Val) (a13 : Val) (call14 : Val) (a19 : Val) (m21 : Val) (arg1 : Val) (arg2 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher__dispatch_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "funcs" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "KeyError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)) (arg0) "instance" (a9)) →
    (a9 ≠ .none) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)) f "hasattr" (g10)) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)) (arg0) "instance" (a13)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [a13, .str "_dispatch"])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) true) →
    (ConcreteAttrRead2 (rt15) (arg0) "instance" (a19)) →
    (ConcreteMethodRead (rt15) (a19) "_dispatch" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1, arg2])) ([]) (rt15) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt2 rt5 rt7 rt15 rt24 arg0 ev1 g3 a9 g10 a13 call14 a19 m21 arg1 arg2 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgae_3 hlg_4 hp_5 hp_6 hga_7 hp_8 hlg_9 hga_10 hcall_0 hp_14 htr_15 hga_16 hgm_17 hcall_1 hp_21
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt8 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)
  let rt11 := rt8
  let rt12 := rt11
  let rt17 := rt15
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher__dispatch_wp.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt11 rt12 rt15 rt17 rt18 rt20 rt24 arg0 ev1 g3 a9 g10 a13 call14 a19 m21 .null arg1 arg2 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_err P ext ctx _ _ _ _ _ hgae_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher_register_instance_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "instance" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "allow_dotted_names" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt1 rt2 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher_register_instance_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher_register_introspection_functions_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "funcs" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher_register_introspection_functions_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt8 : Rt) (rt17 : Rt) (arg3 : Val) (arg0 : Val) (g2 : Val) (m5 : Val) (arg4 : Val) (arg5 : Val) (arg7 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (m14 : Val) (arg1 : Val) (arg2 : Val) (arg6 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCServer___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "logRequests" (arg3)) →
    (ConcreteGlobalRead (rt1) f "SimpleXMLRPCDispatcher" (g2)) →
    (ConcreteMethodRead (rt1) (g2) "__init__" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [arg0, arg4, arg5, arg7])) ([]) (rt1) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "socketserver" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "TCPServer" (a12)) →
    (ConcreteMethodRead (rt8) (a12) "__init__" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg0, arg1, arg2, arg6])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt1 rt8 rt17 arg3 arg0 g2 m5 arg4 arg5 arg7 call7 g9 a12 m14 arg1 arg2 arg6 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hsa_8 hlg_9 hgm_10 hcall_0 hp_14 hlg_15 hga_16 hgm_17 hcall_1 hp_21
  let rt3 := rt1
  let rt4 := rt3
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_SimpleXMLRPCServer___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 rt10 rt11 rt13 rt17 arg3 arg0 g2 m5 .null arg4 arg5 arg7 call7 g9 a12 m14 .null arg1 arg2 arg6 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_resolve_dotted_attribute_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave17bb.w17bb_Lib_xmlrpc_server_py_resolve_dotted_attribute_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_ImportParser___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "code" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_ImportParser___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt8 : Rt) (rt9 : Rt) (rt16 : Rt) (rt31 : Rt) (rt32 : Rt) (k_0 : Val) (arg1 : Val) (arg0 : Val) (g5 : Val) (call7 : Val) (g10 : Val) (a13 : Val) (res14 : Val) (g17 : Val) (a20 : Val) (m22 : Val) (g24 : Val) (a27 : Val) (res28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_ModuleCompleter___init___code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "namespace" (arg1)) →
    (ConcreteAttrWrite ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) (rt4) (arg0) "_global_cache" (.ref (rt3).heap.size)) →
    (ConcreteGlobalRead (rt4) f "set" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_failed_imports" (call7)) →
    (ConcreteGlobalRead (rt9) f "sys" (g10)) →
    (ConcreteAttrRead2 (rt9) (g10) "path" (a13)) →
    (ConcreteBinOp2 (rt9) 26 (a13) (k_0) (res14)) →
    (ConcreteAttrWrite (rt9) (rt16) (arg0) "_curr_sys_path" (res14)) →
    (ConcreteGlobalRead (rt16) f "os" (g17)) →
    (ConcreteAttrRead2 (rt16) (g17) "path" (a20)) →
    (ConcreteMethodRead (rt16) (a20) "dirname" (m22)) →
    (ConcreteGlobalRead (rt16) f "importlib" (g24)) →
    (ConcreteAttrRead2 (rt16) (g24) "__path__" (a27)) →
    (ConcreteBinOp2 (rt16) 26 (a27) (Val.int 0) (res28)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [res28])) ([]) (rt16) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteAttrWrite (rt31) (rt32) (arg0) "_stdlib_path" (call30)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt3 rt4 rt8 rt9 rt16 rt31 rt32 k_0 arg1 arg0 g5 call7 g10 a13 res14 g17 a20 m22 g24 a27 res28 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hsa_3 hsa_4 hlg_5 hcall_0 hp_9 hsa_10 hlg_11 hga_12 hbo_13 hsa_14 hlg_15 hga_16 hgm_17 hlg_18 hga_19 hbo_20 hcall_1 hp_24 hsa_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt11 := rt9
  let rt12 := rt11
  let rt15 := rt12
  let rt18 := rt16
  let rt19 := rt18
  let rt21 := rt19
  let rt25 := rt21
  let rt26 := rt25
  let rt29 := rt26
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_ModuleCompleter___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt6 rt8 rt9 rt11 rt12 rt15 rt16 rt18 rt19 rt21 rt25 rt26 rt29 rt31 rt32 k_0 arg1 arg0 g5 call7 g10 a13 res14 g17 a20 m22 .null g24 a27 res28 call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt19 : Rt) (rt21 : Rt) (rt22 : Rt) (rt29 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (res9 : Val) (g12 : Val) (g14 : Val) (a17 : Val) (call18 : Val) (call20 : Val) (a24 : Val) (m26 : Val) (call28 : Val) (a31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_ModuleCompleter_global_cache_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_global_cache" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "path" (a8)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a8) (k_1) (res9)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (arg0) "_curr_sys_path" (res9)) →
    (ConcreteGlobalRead (rt11) f "list" (g12)) →
    (ConcreteGlobalRead (rt11) f "pkgutil" (g14)) →
    (ConcreteAttrRead2 (rt11) (g14) "iter_modules" (a17)) →
    (ConcreteExtCall2 ext (a17) ((withSelf (.null) [])) ([]) (rt11) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call18])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "_global_cache" (call20)) →
    (ConcreteAttrRead2 (rt22) (arg0) "_failed_imports" (a24)) →
    (ConcreteMethodRead (rt22) (a24) "clear" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg0) "_global_cache" (a31)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (a31) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt11 rt19 rt21 rt22 rt29 k_1 arg0 a2 g5 a8 res9 g12 g14 a17 call18 call20 a24 m26 call28 a31 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hga_4 hbo_5 hsa_6 hlg_7 hlg_8 hga_9 hcall_0 hp_13 hcall_1 hp_17 hsa_18 hga_19 hgm_20 hcall_2 hp_24 hga_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt23 := rt22
  let rt25 := rt23
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_ModuleCompleter_global_cache_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt11 rt13 rt15 rt16 rt19 rt21 rt22 rt23 rt25 rt29 rt30 k_1 arg0 a2 g5 a8 res9 g12 g14 a17 call18 call20 a24 m26 .null call28 a31
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_TokenQueue___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "tokens" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "index" (Val.int 0)) →
    (ConcreteAttrWrite ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "stack" (.ref (rt2).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt1 rt2 rt3 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_TokenQueue___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_make_default_module_completer_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "ModuleCompleter" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl__module_completer_py_make_default_module_completer_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_commands_py_backspace_do_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "reader" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_commands_py_backspace_do_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_commands_py_left_do_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "reader" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_commands_py_left_do_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_commands_py_right_do_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "reader" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_commands_py_right_do_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_completing_reader_py_CompletingReader___post_init___code)) →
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
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_completing_reader_py_CompletingReader___post_init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt9 : Rt) (rt12 : Rt) (rt18 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (rt30 : Rt) (rt31 : Rt) (rt32 : Rt) (k_1 : Val) (arg4 : Val) (arg0 : Val) (g4 : Val) (arg1 : Val) (g6 : Val) (call8 : Val) (g13 : Val) (arg2 : Val) (g15 : Val) (call17 : Val) (g25 : Val) (a28 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_console_py_Console___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "encoding" (arg4)) →
    (ConcreteGlobalRead (rt3) f "isinstance" (g4)) →
    (ConcreteGlobalRead (rt3) f "int" (g6)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg1, g6])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (ConcreteAttrWrite (rt9) (rt12) (arg0) "input_fd" (arg1)) →
    (ConcreteGlobalRead (rt12) f "isinstance" (g13)) →
    (ConcreteGlobalRead (rt12) f "int" (g15)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg2, g15])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) true) →
    (ConcreteAttrWrite (rt18) (rt21) (arg0) "output_fd" (arg2)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "posxy" (k_1)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "height" (Val.int 25)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "width" (Val.int 80)) →
    (ConcreteGlobalRead (rt24) f "RenderedScreen" (g25)) →
    (ConcreteAttrRead2 (rt24) (g25) "empty" (a28)) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [])) ([]) (rt24) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "_rendered_screen" (call29)) →
    (ConcreteAttrWrite (rt31) (rt32) (arg0) "_redraw_visual_cycle" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt3 rt9 rt12 rt18 rt21 rt22 rt23 rt24 rt30 rt31 rt32 k_1 arg4 arg0 g4 arg1 g6 call8 g13 arg2 g15 call17 g25 a28 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 hsa_5 hlg_6 hlg_7 hcall_0 hp_11 htr_12 hsa_13 hlg_14 hlg_15 hcall_1 hp_19 htr_20 hsa_21 hsa_22 hsa_23 hsa_24 hlg_25 hga_26 hcall_2 hp_30 hsa_31 hsa_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt7 := rt5
  let rt11 := rt9
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt26 := rt24
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_console_py_Console___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt21 rt22 rt23 rt24 rt26 rt27 rt30 rt31 rt32 k_1 arg4 arg0 g4 arg1 g6 call8 g13 arg2 g15 call17 g25 a28 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt10 : Rt) (rt13 : Rt) (k_2 : Val) (arg2 : Val) (arg0 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (callkw12 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_console_py_Console_sync_rendered_screen_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg2 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "posxy" (arg2)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_rendered_screen" (arg1)) →
    (ConcreteGlobalRead (rt2) f "trace" (g3)) →
    (ConcreteGlobalRead (rt2) f "len" (g5)) →
    (ConcreteAttrRead2 (rt2) (arg1) "composed_lines" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) (rt2) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (kwNames (k_2) (rt10) = .ok kw11 (rt10)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [.str "console.sync_rendered_screen lines={lines} cursor={cursor}", call9, arg2])) (kw11) (rt10) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt1 rt2 rt10 rt13 k_2 arg2 arg0 arg1 g3 g5 a8 call9 callkw12 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hlg_6 hlg_7 hga_8 hcall_0 hp_12 hp_13 hcall_1 hp_17
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_console_py_Console_sync_rendered_screen_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt7 rt10 rt13 k_2 arg2 arg0 arg1 g3 g5 a8 call9 callkw12 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt9 : Rt) (rt17 : Rt) (rt18 : Rt) (rt26 : Rt) (rt27 : Rt) (rt35 : Rt) (rt36 : Rt) (rt44 : Rt) (rt45 : Rt) (rt53 : Rt) (rt54 : Rt) (rt66 : Rt) (rt67 : Rt) (g1 : Val) (g3 : Val) (arg1 : Val) (res5 : Val) (call7 : Val) (arg0 : Val) (g10 : Val) (g12 : Val) (res14 : Val) (call16 : Val) (g19 : Val) (g21 : Val) (res23 : Val) (call25 : Val) (g28 : Val) (g30 : Val) (res32 : Val) (call34 : Val) (g37 : Val) (g39 : Val) (res41 : Val) (call43 : Val) (g46 : Val) (g48 : Val) (res50 : Val) (call52 : Val) (g55 : Val) (g57 : Val) (g59 : Val) (res61 : Val) (res63 : Val) (call65 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_fancy_termios_py_TermState___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "cast" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3, res5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "iflag" (call7)) →
    (ConcreteGlobalRead (rt9) f "cast" (g10)) →
    (ConcreteGlobalRead (rt9) f "int" (g12)) →
    (ConcreteBinOp2 (rt9) 26 (arg1) (Val.int 1) (res14)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [g12, res14])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "oflag" (call16)) →
    (ConcreteGlobalRead (rt18) f "cast" (g19)) →
    (ConcreteGlobalRead (rt18) f "int" (g21)) →
    (ConcreteBinOp2 (rt18) 26 (arg1) (Val.int 2) (res23)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [g21, res23])) ([]) (rt18) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteAttrWrite (rt26) (rt27) (arg0) "cflag" (call25)) →
    (ConcreteGlobalRead (rt27) f "cast" (g28)) →
    (ConcreteGlobalRead (rt27) f "int" (g30)) →
    (ConcreteBinOp2 (rt27) 26 (arg1) (Val.int 3) (res32)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [g30, res32])) ([]) (rt27) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "lflag" (call34)) →
    (ConcreteGlobalRead (rt36) f "cast" (g37)) →
    (ConcreteGlobalRead (rt36) f "int" (g39)) →
    (ConcreteBinOp2 (rt36) 26 (arg1) (Val.int 4) (res41)) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [g39, res41])) ([]) (rt36) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (ConcreteAttrWrite (rt44) (rt45) (arg0) "ispeed" (call43)) →
    (ConcreteGlobalRead (rt45) f "cast" (g46)) →
    (ConcreteGlobalRead (rt45) f "int" (g48)) →
    (ConcreteBinOp2 (rt45) 26 (arg1) (Val.int 5) (res50)) →
    (ConcreteExtCall2 ext (g46) ((withSelf (.null) [g48, res50])) ([]) (rt45) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteAttrWrite (rt53) (rt54) (arg0) "ospeed" (call52)) →
    (ConcreteGlobalRead (rt54) f "cast" (g55)) →
    (ConcreteGlobalRead (rt54) f "list" (g57)) →
    (ConcreteGlobalRead (rt54) f "bytes" (g59)) →
    (ConcreteBinOp2 (rt54) 26 (g57) (g59) (res61)) →
    (ConcreteBinOp2 (rt54) 26 (arg1) (Val.int 6) (res63)) →
    (ConcreteExtCall2 ext (g55) ((withSelf (.null) [res61, res63])) ([]) (rt54) (rt66) (call65)) →
    (rt66.pendingExc = .null) →
    (ConcreteAttrWrite (rt66) (rt67) (arg0) "cc" (call65)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 62) f none rt = .ok (.none) { rt67 with pyRecursionRemaining := (rt67).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt8 rt9 rt17 rt18 rt26 rt27 rt35 rt36 rt44 rt45 rt53 rt54 rt66 rt67 g1 g3 arg1 res5 call7 arg0 g10 g12 res14 call16 g19 g21 res23 call25 g28 g30 res32 call34 g37 g39 res41 call43 g46 g48 res50 call52 g55 g57 g59 res61 res63 call65 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hbo_4 hcall_0 hp_8 hsa_9 hlg_10 hlg_11 hbo_12 hcall_1 hp_16 hsa_17 hlg_18 hlg_19 hbo_20 hcall_2 hp_24 hsa_25 hlg_26 hlg_27 hbo_28 hcall_3 hp_32 hsa_33 hlg_34 hlg_35 hbo_36 hcall_4 hp_40 hsa_41 hlg_42 hlg_43 hbo_44 hcall_5 hp_48 hsa_49 hlg_50 hlg_51 hlg_52 hbo_53 hbo_54 hcall_6 hp_58 hsa_59
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  let rt29 := rt27
  let rt31 := rt29
  let rt33 := rt31
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt47 := rt45
  let rt49 := rt47
  let rt51 := rt49
  let rt56 := rt54
  let rt58 := rt56
  let rt60 := rt58
  let rt62 := rt60
  let rt64 := rt62
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_fancy_termios_py_TermState___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 rt15 rt17 rt18 rt20 rt22 rt24 rt26 rt27 rt29 rt31 rt33 rt35 rt36 rt38 rt40 rt42 rt44 rt45 rt47 rt49 rt51 rt53 rt54 rt56 rt58 rt60 rt62 rt64 rt66 rt67 g1 g3 arg1 res5 call7 arg0 g10 g12 res14 call16 g19 g21 res23 call25 g28 g30 res32 call34 g37 g39 res41 call43 g46 g48 res50 call52 g55 g57 g59 res61 res63 call65
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41) (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_44) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_48 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49) (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (concrete_loadGlobal_of_read _ _ _ _ hlg_51) (concrete_loadGlobal_of_read _ _ _ _ hlg_52) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_53) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_54) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_58 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_59)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_fancycompleter_py_Completer_attr_matches_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_attr_matches" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "ValueError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.ref (rt7).heap.size) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) })).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_fancycompleter_py_Completer_attr_matches_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_historical_reader_py_HistoricalReader_finish_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_historical_reader_py_HistoricalReader_finish_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_reader_py_make_default_commands_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "vars" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt2 rt5 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlge_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib__pyrepl_reader_py_make_default_commands_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt14 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt37 : Rt) (rt48 : Rt) (rt59 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (call13 : Val) (g15 : Val) (g17 : Val) (call19 : Val) (res21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (a32 : Val) (m34 : Val) (call36 : Val) (g38 : Val) (a41 : Val) (a43 : Val) (m45 : Val) (call47 : Val) (g49 : Val) (a52 : Val) (a54 : Val) (m56 : Val) (call58 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib_xmlrpc_server_py_DocCGIXMLRPCRequestHandler_handle_get_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "generate_html_documentation" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (call4) "encode" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "utf-8"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "print" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [.str "Content-Type: text/html"])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "print" (g15)) →
    (ConcreteGlobalRead (rt14) f "len" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [call9])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteBinOp2 (rt20) 6 (.str "Content-Length: %d") (call19) (res21)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [res21])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "print" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "sys" (g29)) →
    (ConcreteAttrRead2 (rt28) (g29) "stdout" (a32)) →
    (ConcreteMethodRead (rt28) (a32) "flush" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [])) ([]) (rt28) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteGlobalRead (rt37) f "sys" (g38)) →
    (ConcreteAttrRead2 (rt37) (g38) "stdout" (a41)) →
    (ConcreteAttrRead2 (rt37) (a41) "buffer" (a43)) →
    (ConcreteMethodRead (rt37) (a43) "write" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [call9])) ([]) (rt37) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteGlobalRead (rt48) f "sys" (g49)) →
    (ConcreteAttrRead2 (rt48) (g49) "stdout" (a52)) →
    (ConcreteAttrRead2 (rt48) (a52) "buffer" (a54)) →
    (ConcreteMethodRead (rt48) (a54) "flush" (m56)) →
    (ConcreteExtCall2 ext (m56) ((withSelf (.null) [])) ([]) (rt48) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt5 rt10 rt14 rt20 rt24 rt28 rt37 rt48 rt59 arg0 m2 call4 m7 call9 g11 call13 g15 g17 call19 res21 call23 g25 call27 g29 a32 m34 call36 g38 a41 a43 m45 call47 g49 a52 a54 m56 call58 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hp_11 hlg_12 hcall_2 hp_16 hlg_17 hlg_18 hcall_3 hp_22 hbo_23 hcall_4 hp_27 hlg_28 hcall_5 hp_32 hlg_33 hga_34 hgm_35 hcall_6 hp_39 hlg_40 hga_41 hga_42 hgm_43 hcall_7 hp_47 hlg_48 hga_49 hga_50 hgm_51 hcall_8 hp_55
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt22 := rt20
  let rt26 := rt24
  let rt30 := rt28
  let rt31 := rt30
  let rt33 := rt31
  let rt39 := rt37
  let rt40 := rt39
  let rt42 := rt40
  let rt44 := rt42
  let rt50 := rt48
  let rt51 := rt50
  let rt53 := rt51
  let rt55 := rt53
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib_xmlrpc_server_py_DocCGIXMLRPCRequestHandler_handle_get_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt33 rt37 rt39 rt40 rt42 rt44 rt48 rt50 rt51 rt53 rt55 rt59 arg0 m2 .null call4 m7 .null call9 g11 call13 g15 g17 call19 res21 call23 g25 call27 g29 a32 m34 .null call36 g38 a41 a43 m45 .null call47 g49 a52 a54 m56 .null call58
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_22 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_47 (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_55

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bc.w17bc_Lib_xmlrpc_server_py_XMLRPCDocGenerator___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "server_name" (.str "XML-RPC Server Documentation")) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "server_documentation" (.str "This server exports the following methods through the XML-RPC protocol.")) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "server_title" (.str "XML-RPC Server Documentation")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt1 rt2 rt3 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17bc.w17bc_Lib_xmlrpc_server_py_XMLRPCDocGenerator___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt17 : Rt) (rt22 : Rt) (rt27 : Rt) (rt32 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (g13 : Val) (a16 : Val) (g18 : Val) (a21 : Val) (g23 : Val) (a26 : Val) (g28 : Val) (a31 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bd.w17bd_Lib__pyrepl_readline_py_ReadlineAlikeReader___post_init___code)) →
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
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__post_init__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "maybe_accept" (g13)) →
    (ConcreteAttrRead2 (rt12) (arg0) "commands" (a16)) →
    (ConcreteSetItem (rt12) (rt17) (a16) (.str "maybe_accept") (g13)) →
    (ConcreteGlobalRead (rt17) f "maybe_accept" (g18)) →
    (ConcreteAttrRead2 (rt17) (arg0) "commands" (a21)) →
    (ConcreteSetItem (rt17) (rt22) (a21) (.str "maybe-accept") (g18)) →
    (ConcreteGlobalRead (rt22) f "backspace_dedent" (g23)) →
    (ConcreteAttrRead2 (rt22) (arg0) "commands" (a26)) →
    (ConcreteSetItem (rt22) (rt27) (a26) (.str "backspace_dedent") (g23)) →
    (ConcreteGlobalRead (rt27) f "backspace_dedent" (g28)) →
    (ConcreteAttrRead2 (rt27) (arg0) "commands" (a31)) →
    (ConcreteSetItem (rt27) (rt32) (a31) (.str "backspace-dedent") (g28)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt6 rt8 rt12 rt17 rt22 rt27 rt32 cf2 g3 dv5 arg0 sup7 sa9 call11 g13 a16 g18 a21 g23 a26 g28 a31 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12 hlg_13 hga_14 hsi_15 hlg_16 hga_17 hsi_18 hlg_19 hga_20 hsi_21 hlg_22 hga_23 hsi_24
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt19 := rt17
  let rt20 := rt19
  let rt24 := rt22
  let rt25 := rt24
  let rt29 := rt27
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave17bd.w17bd_Lib__pyrepl_readline_py_ReadlineAlikeReader___post_init___wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt19 rt20 rt22 rt24 rt25 rt27 rt29 rt30 rt32 cf2 g3 dv5 arg0 sup7 sa9 call11 g13 a16 g18 a21 g23 a26 g28 a31 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_24)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bd.w17bd_Lib__pyrepl_readline_py__get_first_indentation_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17bd.w17bd_Lib__pyrepl_readline_py__get_first_indentation_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (k_1 : Val) (k_4 : Val) (k_5 : Val) (k_13 : Val) (arg0 : Val) (mod1 : Val) (impv3 : Val) (dv5 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bd.w17bd_Lib__pyrepl_simple_interact_py_run_multiline_interactive_console_code k_1 k_4 k_5 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "readline" (k_1) (Val.int 1) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "_setup" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteAttrErr (rt6) (rt8) (dv5) "locals" (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 12 } (ev7) (rt8))
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt2 rt4 rt6 rt8 k_1 k_4 k_5 k_13 arg0 mod1 impv3 dv5 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hp_6 hp_7 hgae_8
  have hw := (PyLean.Bytecode.Wave17bd.w17bd_Lib__pyrepl_simple_interact_py_run_multiline_interactive_console_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 k_1 k_4 k_5 k_13 arg0 mod1 impv3 dv5 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_err P ext ctx _ _ _ _ _ hgae_8)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt14 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (m4 : Val) (call6 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bd.w17bd_Lib_curses_textpad_py_Textbox___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "win" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "insert_mode" (arg2)) →
    (ConcreteMethodRead (rt2) (arg0) "_update_max_yx" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "stripspaces" (Val.int 1)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "lastcmd" (.none)) →
    (ConcreteMethodRead (rt9) (arg1) "keypad" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [Val.int 1])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt1 rt2 rt7 rt8 rt9 rt14 arg1 arg0 arg2 m4 call6 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hgm_5 hcall_0 hp_9 hsa_10 hsa_11 hgm_12 hcall_1 hp_16
  let rt3 := rt2
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave17bd.w17bd_Lib_curses_textpad_py_Textbox___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt7 rt8 rt9 rt10 rt14 arg1 arg0 arg2 m4 .null call6 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bd.w17bd_Lib_curses_textpad_py_Textbox_gather_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_update_max_yx" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17bd.w17bd_Lib_curses_textpad_py_Textbox_gather_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bd.w17bd_Lib_idlelib_autocomplete_py_AutoComplete___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "editwin" (arg1)) →
    (arg1 = .none) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "tags" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "autocompletewindow" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_delayed_completion_id" (.none)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_delayed_completion_index" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hp_4 hsa_5 hsa_6 hsa_7 hsa_8
  have hw := (PyLean.Bytecode.Wave17bd.w17bd_Lib_idlelib_autocomplete_py_AutoComplete___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17bd.w17bd_Lib_idlelib_autocomplete_py_AutoComplete__delayed_open_completions_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_delayed_completion_id" (.none) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17bd.w17bd_Lib_idlelib_autocomplete_py_AutoComplete__delayed_open_completions_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard92_bridge_count : Nat := 75
def shard92_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard92_bridge_thm : shard92_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-92"
    pyFile := "Lib/configparser.py"
    pyFns := ["libBridgesExt_shard_92"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (38 ok, 37 err; 49 pure, 26 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt92.lean"
    status := .proven
    prop := ``shard92_bridge_spec
    thm := some ``shard92_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt92
