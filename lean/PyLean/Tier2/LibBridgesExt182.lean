import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22e
import PyLean.Bytecode.Wave22f
import PyLean.Bytecode.Wave22g

/-!
PyLean.Tier2.LibBridgesExt182 — Auto-generated ConcreteBridgeExt2 Shards (Shard 182, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt182

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt12 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt24 : Rt) (rt25 : Rt) (rt28 : Rt) (rt38 : Rt) (rt39 : Rt) (rt45 : Rt) (rt46 : Rt) (rt51 : Rt) (arg4 : Val) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g3 : Val) (arg3 : Val) (g5 : Val) (res7 : Val) (res9 : Val) (call11 : Val) (call13 : Val) (m21 : Val) (call23 : Val) (a27 : Val) (g29 : Val) (a32 : Val) (g33 : Val) (a36 : Val) (call37 : Val) (g40 : Val) (a43 : Val) (call44 : Val) (m48 : Val) (call50 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter___init___L180_code)) →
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
    ((arg4 : Val) ≠ Val.none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_prog" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_indent_increment" (arg2)) →
    (ConcreteGlobalRead (rt2) f "min" (g3)) →
    (ConcreteGlobalRead (rt2) f "max" (g5)) →
    (ConcreteBinOp2 (rt2) 10 (arg4) (Val.int 20) (res7)) →
    (ConcreteBinOp2 (rt2) 5 (arg2) (Val.int 2) (res9)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [res7, res9])) ([]) (rt2) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg3, call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_max_help_position" (call13)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_width" (arg4)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "_current_indent" (Val.int 0)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "_level" (Val.int 0)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_action_max_length" (Val.int 0)) →
    (ConcreteMethodRead (rt19) (arg0) "_Section" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg0, .none])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "_root_section" (call23)) →
    (ConcreteAttrRead2 (rt25) (arg0) "_root_section" (a27)) →
    (ConcreteAttrWrite (rt25) (rt28) (arg0) "_current_section" (a27)) →
    (ConcreteGlobalRead (rt28) f "_re" (g29)) →
    (ConcreteAttrRead2 (rt28) (g29) "compile" (a32)) →
    (ConcreteGlobalRead (rt28) f "_re" (g33)) →
    (ConcreteAttrRead2 (rt28) (g33) "ASCII" (a36)) →
    (ConcreteExtCall2 ext (a32) ((withSelf (.null) [.str "\\s+", a36])) ([]) (rt28) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteAttrWrite (rt38) (rt39) (arg0) "_whitespace_matcher" (call37)) →
    (ConcreteGlobalRead (rt39) f "_re" (g40)) →
    (ConcreteAttrRead2 (rt39) (g40) "compile" (a43)) →
    (ConcreteExtCall2 ext (a43) ((withSelf (.null) [.str "\\n\\n\\n+"])) ([]) (rt39) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteAttrWrite (rt45) (rt46) (arg0) "_long_break_matcher" (call44)) →
    (ConcreteMethodRead (rt46) (arg0) "_set_color" (m48)) →
    (ConcreteExtCall2 ext (m48) ((withSelf (.null) [.bool false])) ([]) (rt46) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 66) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt1 rt2 rt12 rt14 rt15 rt16 rt17 rt18 rt19 rt24 rt25 rt28 rt38 rt39 rt45 rt46 rt51 arg4 arg1 arg0 arg2 g3 arg3 g5 res7 res9 call11 call13 m21 call23 a27 g29 a32 g33 a36 call37 g40 a43 call44 m48 call50 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hlg_8 hlg_9 hbo_10 hbo_11 hcall_0 hp_15 hcall_1 hp_19 hsa_20 hsa_21 hsa_22 hsa_23 hsa_24 hgm_25 hcall_2 hp_29 hsa_30 hga_31 hsa_32 hlg_33 hga_34 hlg_35 hga_36 hcall_3 hp_40 hsa_41 hlg_42 hga_43 hcall_4 hp_47 hsa_48 hgm_49 hcall_5 hp_53
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt20 := rt19
  let rt26 := rt25
  let rt30 := rt28
  let rt31 := rt30
  let rt34 := rt31
  let rt35 := rt34
  let rt41 := rt39
  let rt42 := rt41
  let rt47 := rt46
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter___init___L180_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt24 rt25 rt26 rt28 rt30 rt31 rt34 rt35 rt38 rt39 rt41 rt42 rt45 rt46 rt47 rt51 arg4 arg1 arg0 arg2 g3 arg3 g5 res7 res9 call11 call13 m21 .null call23 a27 g29 a32 g33 a36 call37 g40 a43 call44 m48 .null call50
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_40 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41) (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_47 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_48) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_49) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_53

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (a9 : Val) (a13 : Val) (res14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__dedent_L247_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_current_indent" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_indent_increment" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (a2) (a4) (res5)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_current_indent" (res5)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_current_indent" (a9)) →
    (ConcreteCompare 188 (a9) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_level" (a13)) →
    (ConcreteBinOp2 (rt7) 23 (a13) (Val.int 1) (res14)) →
    (ConcreteAttrWrite (rt7) (rt16) (arg0) "_level" (res14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 24) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt7 rt16 arg0 a2 a4 res5 a9 a13 res14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hbo_3 hsa_4 hga_5 hcm_6 hga_7 hbo_8 hsa_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt7
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__dedent_L247_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt8 rt10 rt12 rt15 rt16 arg0 a2 a4 res5 a9 a13 res14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__format_action_L577_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "min" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__format_action_L577_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt7 : Rt) (rt13 : Rt) (rt14 : Rt) (rt22 : Rt) (rt27 : Rt) (k_1 : Val) (arg0 : Val) (arg6 : Val) (dv3 : Val) (a6 : Val) (arg1 : Val) (a9 : Val) (fn12 : Val) (a16 : Val) (a20 : Val) (call21 : Val) (m24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__format_action_invocation_L632_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg6)) } = rt2) →
    (6 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt4) (dv3) "_theme" (a6)) →
    (cellSet (Val.ref (rt1).heap.size) (a6) (rt4) = .ok () rt7) →
    (ConcreteAttrRead2 (rt7) (arg1) "option_strings" (a9)) →
    (ConcreteTruthy (rt7) (a9) true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt7 with heap := (rt7).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn12 rt13) →
    ((setFuncAttrBody 8 (.ref (rt7).heap.size) (fn12) : RM Unit) (rt13) = .ok () rt14) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg1) "nargs" (a16)) →
    (ConcreteCompare 88 (a16) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 (rt14) (arg1) "option_strings" (a20)) →
    (ConcreteExtCall2 ext (fn12) ((withSelf (.null) [a20])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt22) (.str ", ") "join" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [call21])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt1 rt2 rt4 rt7 rt13 rt14 rt22 rt27 k_1 arg0 arg6 dv3 a6 arg1 a9 fn12 a16 a20 call21 m24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hga_9 hp_10 hga_11 htr_12 hp_13 hp_14 hp_15 hga_16 hcm_17 hga_18 hcall_0 hp_22 hp_23 hgm_24 hcall_1 hp_28
  let rt5 := rt4
  let rt8 := rt7
  let rt11 := rt8
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__format_action_invocation_L632_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt7 rt8 rt11 rt13 rt14 rt15 rt17 rt19 rt22 rt23 rt27 k_1 arg0 arg6 dv3 a6 arg1 a9 fn12 a16 a20 call21 m24 .null call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) hp_13 hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt22 : Rt) (rt26 : Rt) (rt28 : Rt) (rt32 : Rt) (k_4 : Val) (k_6 : Val) (k_10 : Val) (arg0 : Val) (arg15 : Val) (dv3 : Val) (a6 : Val) (arg4 : Val) (arg1 : Val) (arg2 : Val) (a10 : Val) (fmt11 : Val) (dv13 : Val) (a16 : Val) (fmt17 : Val) (a20 : Val) (fmt21 : Val) (a24 : Val) (fmt25 : Val) (fmt27 : Val) (a30 : Val) (fmt31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__format_usage_L351_code k_4 k_6 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (f.fast[15]? = some arg15) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg15)) } = rt2) →
    (15 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt4) (dv3) "_theme" (a6)) →
    (5 < f.fast.size) →
    ((arg4 : Val) ≠ Val.none) →
    ((arg1 : Val) = Val.none) →
    (ConcreteTruthy (rt4) (arg2) false) →
    (ConcreteAttrRead2 (rt4) (a6) "prog" (a10)) →
    (∀ sv, (a10 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a10) (.null) (rt4) (rt12) (fmt11)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt12) = .ok dv13 rt14) →
    ((dv13 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt14) (dv13) "_prog" (a16)) →
    (∀ sv, (a16 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a16) (.null) (rt14) (rt18) (fmt17)) →
    (ConcreteAttrRead2 (rt18) (a6) "reset" (a20)) →
    (∀ sv, (a20 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a20) (.null) (rt18) (rt22) (fmt21)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt22) (a6) "usage" (a24)) →
    (∀ sv, (a24 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a24) (.null) (rt22) (rt26) (fmt25)) →
    (∀ sv, (arg4 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg4) (.null) (rt26) (rt28) (fmt27)) →
    (ConcreteAttrRead2 (rt28) (a6) "reset" (a30)) →
    (∀ sv, (a30 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a30) (.null) (rt28) (rt32) (fmt31)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (.str (String.join (([fmt25, fmt27, fmt31, Val.str (String.join (([fmt11, fmt17, fmt21] : List Val).map fun | Val.str sv => sv | _ => "")), Val.str "\n\n"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt1 rt2 rt4 rt12 rt14 rt18 rt22 rt26 rt28 rt32 k_4 k_6 k_10 arg0 arg15 dv3 a6 arg4 arg1 arg2 a10 fmt11 dv13 a16 fmt17 a20 fmt21 a24 fmt25 fmt27 a30 fmt31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hga_11 hp_12 hp_13 hp_14 htr_15 hga_16 hp_17 hfm_18 hp_19 hp_20 hga_21 hp_22 hfm_23 hga_24 hp_25 hfm_26 hp_27 hga_28 hp_29 hfm_30 hp_31 hfm_32 hga_33 hp_34 hfm_35
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt15 := rt14
  let rt19 := rt18
  let rt23 := rt22
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__format_usage_L351_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt9 rt12 rt14 rt15 rt18 rt19 rt22 rt23 rt26 rt28 rt29 rt32 k_4 k_6 k_10 arg0 arg15 dv3 a6 arg4 arg1 arg2 a10 fmt11 dv13 a16 fmt17 a20 fmt21 a24 fmt25 fmt27 a30 fmt31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 hp_13 hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_18) hp_19 hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_26) hp_27 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) hp_29 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_30) hp_31 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) hp_34 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_35)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt14 : Rt) (rt19 : Rt) (rt26 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (mod13 : Val) (m16 : Val) (call18 : Val) (m23 : Val) (arg2 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__split_lines_L774_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_whitespace_matcher" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "sub" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str " ", arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (call6) "strip" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "textwrap" (.none) (Val.int 0) (rt12) (rt14) (mod13)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt14) (arg0) "_decolor" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [call11])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (call18) (call11) (.bool true)) →
    (ConcreteMethodRead (rt19) (mod13) "wrap" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [call11, arg2])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt7 rt12 rt14 rt19 rt26 arg0 a2 m4 arg1 call6 m9 call11 mod13 m16 call18 m23 arg2 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13 hp_14 him_15 hp_16 hgm_17 hcall_2 hp_21 hp_22 hcm_23 hgm_24 hcall_3 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt15 := rt14
  let rt20 := rt19
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py_HelpFormatter__split_lines_L774_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt12 rt14 rt15 rt19 rt20 rt22 rt26 arg0 a2 m4 .null arg1 call6 m9 .null call11 mod13 m16 .null call18 m23 .null arg2 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_15 fr)) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__AppendConstAction___init___L1240_code k_1)) →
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
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__AppendConstAction___init___L1240_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__AttributeHolder___repr___L119_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__AttributeHolder___repr___L119_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__AttributeHolder__get_kwargs_L134_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__dict__" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "items" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt9 rt11 g1 arg0 a4 m6 call8 call10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__AttributeHolder__get_kwargs_L134_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 g1 arg0 a4 m6 .null call8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__CountAction___init___L1269_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__CountAction___init___L1269_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__HelpAction___init___L1294_code k_1)) →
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
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__HelpAction___init___L1294_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__StoreConstAction___init___L1137_code k_1)) →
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
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__StoreConstAction___init___L1137_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__StoreFalseAction___init___L1181_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__StoreFalseAction___init___L1181_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__StoreTrueAction___init___L1162_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__StoreTrueAction___init___L1162_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt18 : Rt) (k_2 : Val) (cf2 : Val) (arg1 : Val) (arg2 : Val) (g5 : Val) (g7 : Val) (a10 : Val) (arg0 : Val) (call11 : Val) (m14 : Val) (arg3 : Val) (callkw17 : Val) (kw16 : List String) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction__ChoicesPseudoAction___init___L1346_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_SubParsersAction" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "_ChoicesPseudoAction" (a10)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a10, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt12) (call11) "__init__" (m14)) →
    (kwNames (k_2) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok kw16 ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref (rt12).heap.size, arg1, arg3, arg1])) (kw16) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt12 rt18 k_2 cf2 arg1 arg2 g5 g7 a10 arg0 call11 m14 arg3 callkw17 kw16 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 htr_9 hlg_10 hlg_11 hga_12 hcall_0 hp_16 hp_17 hgm_18 hp_19 hcall_1 hp_23
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction__ChoicesPseudoAction___init___L1346_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt9 rt12 rt13 rt18 k_2 cf2 arg1 arg2 g5 g7 a10 arg0 call11 m14 .null arg3 callkw17 kw16 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction___call___L1423_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg3) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 k_1 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction___call___L1423_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (arg2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction___init___L1354_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_prog_prefix" (arg2) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt4 k_1 cf2 arg2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsae_5
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction___init___L1354_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 arg2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_5)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction_add_parser_L1379_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg3) "get" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_7 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__SubParsersAction_add_parser_L1379_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (cf2 : Val) (arg5 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__VersionAction___init___L1315_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[5]? = some arg5) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    ((arg5 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "_" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt4 k_2 cf2 arg5 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlge_5
  have hw := (PyLean.Bytecode.Wave22e.w22e_Lib_argparse_py__VersionAction___init___L1315_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_2 cf2 arg5 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_5)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (k_8 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser___init___L2008_code k_0 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (21 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt4 k_0 k_8 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser___init___L2008_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 k_8 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt16 : Rt) (k_0 : Val) (k_1 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (callkw7 : Val) (m10 : Val) (a13 : Val) (arg1 : Val) (callkw15 : Val) (kw6 : List String) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_formatter_L2874_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "formatter_class" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "prog" (a5)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a5])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt8) (callkw7) "_set_color" (m10)) →
    (ConcreteAttrRead2 (rt8) (arg0) "color" (a13)) →
    (kwNames (k_1) (rt8) = .ok kw14 (rt8)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a13, arg1])) (kw14) (rt8) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (callkw7) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt8 rt16 k_0 k_1 arg0 m2 a5 callkw7 m10 a13 arg1 callkw15 kw6 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hp_4 hcall_0 hp_8 hp_9 hgm_10 hga_11 hp_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_formatter_L2874_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt8 rt9 rt12 rt16 k_0 k_1 arg0 m2 .null a5 callkw7 m10 .null a13 arg1 callkw15 kw6 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (res7 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_option_tuples_L2621_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "prefix_chars" (a2)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) 26 (arg1) (Val.int 0) (res3)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a2) (res3) true) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) 26 (arg1) (Val.int 1) (res7)) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a2) (res7) true) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "allow_abbrev" (a12)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a12) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 25) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P f rt k_2 k_3 arg0 a2 arg1 res3 res7 a12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hbo_5 hct_6 hbo_7 hct_8 hga_9 htr_10
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_option_tuples_L2621_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 rt8 rt10 rt11 rt14 k_2 k_3 arg0 a2 arg1 res3 res7 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_10)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt17 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (a7 : Val) (call8 : Val) (g10 : Val) (call12 : Val) (arg2 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_value_L2790_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_registry_get" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "type" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "type" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "type", a5, a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "callable" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteExtCall2 ext (call8) ((withSelf (.null) [arg2])) ([]) (rt13) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt9 rt13 rt17 arg0 m2 arg1 a5 a7 call8 g10 call12 arg2 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hga_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15 htr_16 hcall_2 hp_20 hp_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt11 := rt9
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_value_L2790_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt11 rt13 rt15 rt17 arg0 m2 .null arg1 a5 a7 call8 g10 call12 arg2 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_values_L2743_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__get_values_L2743_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt18 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (arg2 : Val) (call10 : Val) (g12 : Val) (m15 : Val) (call17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__match_argument_L2536_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_nargs_pattern" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "_re" (g6)) →
    (ConcreteAttrRead2 (rt5) (g6) "match" (a9)) →
    (ConcreteExtCall2 ext (a9) ((withSelf (.null) [call4, arg2])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    ((call10 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt11) f "len" (g12)) →
    (ConcreteMethodRead (rt11) (call10) "group" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [Val.int 1])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt5 rt11 rt18 rt20 arg0 m2 arg1 call4 g6 a9 arg2 call10 g12 m15 call17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hcall_1 hp_14 hp_15 hp_16 hlg_17 hgm_18 hcall_2 hp_22 hcall_3 hp_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__match_argument_L2536_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 rt13 rt14 rt18 rt20 arg0 m2 .null arg1 call4 g6 a9 arg2 call10 g12 m15 .null call17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__parse_known_args2_L2161_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__parse_known_args2_L2161_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__warning_L2960_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_get_theme" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 k_0 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser__warning_L2960_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (k_10 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser_add_subparsers_L2090_code k_7 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_subparsers" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 k_7 k_10 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser_add_subparsers_L2090_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 k_10 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser_parse_known_intermixed_args_L2721_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_get_positional_actions" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_ArgumentParser_parse_known_intermixed_args_L2721_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt11 : Rt) (k_3 : Val) (arg0 : Val) (arg1 : Val) (dv4 : Val) (a7 : Val) (dv10 : Val) (a13 : Val) (g16 : Val) (a19 : Val) (a21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_FileType___call___L1500_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (ConcreteCompare 88 (arg1) (.str "-") (.bool true)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv4 rt5) →
    ((dv4 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt5) (dv4) "_mode" (a7)) →
    (ConcreteContains (rt5) (a7) (.str "r") true) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt11) (dv10) "_mode" (a13)) →
    (ConcreteContains (rt11) (a13) (.str "b") true) →
    (ConcreteGlobalRead (rt11) f "_sys" (g16)) →
    (ConcreteAttrRead2 (rt11) (g16) "stdin" (a19)) →
    (ConcreteAttrRead2 (rt11) (a19) "buffer" (a21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (a21) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt1 rt5 rt11 k_3 arg0 arg1 dv4 a7 dv10 a13 g16 a19 a21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcm_4 hp_5 hp_6 hga_7 hct_8 hp_9 hp_10 hga_11 hct_12 hlg_13 hga_14 hga_15
  let rt2 := rt1
  let rt6 := rt5
  let rt9 := rt6
  let rt12 := rt11
  let rt15 := rt12
  let rt17 := rt15
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_FileType___call___L1500_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt5 rt6 rt9 rt11 rt12 rt15 rt17 rt18 rt20 k_3 arg0 arg1 dv4 a7 dv10 a13 g16 a19 a21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8) hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_15)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_FileType___repr___L1520_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_mode" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py_FileType___repr___L1520_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer__add_action_L1708_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_check_conflict" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer__add_action_L1708_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_1 : Val) (k_2 : Val) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer__add_container_actions_L1732_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteAttrErr (rt2) (rt5) (arg0) "_action_groups" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 rt5 k_1 k_2 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgae_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer__add_container_actions_L1732_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 k_2 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt24 : Rt) (k_4 : Val) (arg2 : Val) (m4 : Val) (call6 : Val) (g10 : Val) (g12 : Val) (g14 : Val) (g16 : Val) (g20 : Val) (arg1 : Val) (callkw23 : Val) (kw22 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer__get_positional_kwargs_L1778_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (.str "required") false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "nargs"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (call6) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt7) f "OPTIONAL" (g10)) →
    (ConcreteGlobalRead (rt7) f "ZERO_OR_MORE" (g12)) →
    (ConcreteGlobalRead (rt7) f "REMAINDER" (g14)) →
    (ConcreteGlobalRead (rt7) f "SUPPRESS" (g16)) →
    (ConcreteContains ({ rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) }) (.ref (rt7).heap.size) (call6) true) →
    (ConcreteGlobalRead ({ rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) }) f "dict" (g20)) →
    (kwNames (k_4) ({ { rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) = .ok kw22 ({ { rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [arg2, arg1, .ref ({ rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) }).heap.size])) (kw22) ({ { rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt24) (callkw23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (callkw23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt7 rt24 k_4 arg2 m4 call6 g10 g12 g14 g16 g20 arg1 callkw23 kw22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hgm_3 hcall_0 hp_7 hp_8 hcm_9 hlg_10 hlg_11 hlg_12 hlg_13 hct_14 hlg_15 hp_16 hcall_1 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := { rt17 with heap := (rt17).heap.push (.tuple ([g10, g12, g14, g16] : List Val).toArray) }
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer__get_positional_kwargs_L1778_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt11 rt13 rt15 rt17 rt19 rt21 rt24 k_4 arg2 m4 .null call6 g10 g12 g14 g16 g20 arg1 callkw23 kw22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_13 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer_add_argument_L1639_code k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "prefix_chars" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 k_13 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ActionsContainer_add_argument_L1639_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_13 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (k_6 : Val) (cf2 : Val) (arg4 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ArgumentGroup___init___L1894_code k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (9 < f.fast.size) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg4) (.str "prefix_chars") (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt4 k_2 k_6 cf2 arg4 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcte_4
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ArgumentGroup___init___L1894_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_2 k_6 cf2 arg4 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_4)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt19 : Rt) (cf2 : Val) (g3 : Val) (g5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (a14 : Val) (m16 : Val) (call18 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ArgumentGroup__add_action_L1924_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ArgumentGroup" (g5)) →
    (ConcreteExtCall2 ext (g3) ([g5, arg0]) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "_add_action" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (arg0) "_group_actions" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "append" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [call11])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call11) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt8 rt12 rt19 cf2 g3 g5 arg0 sup7 sa9 arg1 call11 a14 m16 call18 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hga_8 hcall_1 hp_12 hp_13 hga_14 hgm_15 hcall_2 hp_19
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt13 := rt12
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ArgumentGroup__add_action_L1924_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt19 cf2 g3 g5 arg0 sup7 sa9 arg1 call11 a14 m16 .null call18 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt19 : Rt) (cf2 : Val) (g3 : Val) (g5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (a14 : Val) (m16 : Val) (call18 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ArgumentGroup__remove_action_L1929_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ArgumentGroup" (g5)) →
    (ConcreteExtCall2 ext (g3) ([g5, arg0]) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "_remove_action" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "_group_actions" (a14)) →
    (ConcreteMethodRead (rt12) (a14) "remove" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [arg1])) ([]) (rt12) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt8 rt12 rt19 cf2 g3 g5 arg0 sup7 sa9 arg1 call11 a14 m16 call18 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hga_8 hcall_1 hp_12 hga_13 hgm_14 hcall_2 hp_18
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt13 := rt12
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__ArgumentGroup__remove_action_L1929_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt19 cf2 g3 g5 arg0 sup7 sa9 arg1 call11 a14 m16 .null call18 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__MutuallyExclusiveGroup___init___L1938_code)) →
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
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__MutuallyExclusiveGroup___init___L1938_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt18 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a13 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__MutuallyExclusiveGroup__add_action_L1943_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "required" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_container" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "_add_action" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_group_actions" (a13)) →
    (ConcreteMethodRead (rt11) (a13) "append" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [call10])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call10) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt11 rt18 arg1 a2 arg0 a6 m8 call10 a13 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hgm_5 hcall_0 hp_9 hp_10 hga_11 hgm_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py__MutuallyExclusiveGroup__add_action_L1943_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt14 rt18 arg1 a2 arg0 a6 m8 .null call10 a13 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py___getattr___L2968_code k_1 k_2 k_6)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "1.1") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_argparse_py___getattr___L2968_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt7 : Rt) (rt8 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (rt18 : Rt) (rt22 : Rt) (rt26 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg2 : Val) (arg5 : Val) (arg6 : Val) (g4 : Val) (call6 : Val) (fn9 : Val) (fn13 : Val) (fn16 : Val) (g19 : Val) (arg0 : Val) (call21 : Val) (g23 : Val) (arg1 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_compare_L436_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg6)) } = rt3) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "object" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [])) ([]) (rt3) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (cellSet (Val.ref (rt2).heap.size) (call6) (rt7) = .ok () rt8) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt8 with heap := (rt8).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn9 rt10) →
    ((setFuncAttrBody 8 (.ref (rt8).heap.size) (fn9) : RM Unit) (rt10) = .ok () rt11) →
    (cellSet (Val.ref (rt1).heap.size) (fn9) (rt11) = .ok () rt12) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt12 with heap := (rt12).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt12).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt15 with heap := (rt15).heap.push (.tuple ([Val.ref (rt2).heap.size] : List Val).toArray) }) = .ok fn16 rt17) →
    ((setFuncAttrBody 8 (.ref (rt15).heap.size) (fn16) : RM Unit) (rt17) = .ok () rt18) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "type" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg0])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "type" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg1])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (((((if pyIs (rt26) (call21) (call25) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.bool false) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt1 rt2 rt3 rt7 rt8 rt10 rt11 rt12 rt14 rt15 rt17 rt18 rt22 rt26 k_1 k_2 k_3 arg2 arg5 arg6 g4 call6 fn9 fn13 fn16 g19 arg0 call21 g23 arg1 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hlg_11 hcall_0 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hlg_26 hcall_1 hp_30 hlg_31 hcall_2 hp_35 hp_36
  let rt5 := rt3
  let rt20 := rt18
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_compare_L436_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt8 rt10 rt11 rt12 rt14 rt15 rt17 rt18 rt20 rt22 rt24 rt26 k_1 k_2 k_3 arg2 arg5 arg6 g4 call6 fn9 fn13 fn16 g19 arg0 call21 g23 arg1 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35 hp_36

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_6 : Val) (arg1 : Val) (arg2 : Val) (arg4 : Val) (arg5 : Val) (arg7 : Val) (arg8 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_dump_L117_code k_1 k_2 k_3 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg5)) } = rt4) →
    (5 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg7)) } = rt5) →
    (7 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg8)) } = rt6) →
    (8 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "_colorize" (k_1) (Val.int 0) (rt6) (rt8) (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 10 } (ev7) (rt8))
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_1 k_2 k_3 k_6 arg1 arg2 arg4 arg5 arg7 arg8 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hime_18
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_dump_L117_wp.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_1 k_2 k_3 k_6 arg1 arg2 arg4 arg5 arg7 arg8 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_18 fr))

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (rt9 : Rt) (k_1 : Val) (arg1 : Val) (fn2 : Val) (dv6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_fix_missing_locations_L246_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn2 rt3) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn2) : RM Unit) (rt3) = .ok () rt4) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (fn2) (rt4) = .ok () rt5) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (dv6) ((withSelf (.null) [arg0, Val.int 1, Val.int 0, Val.int 1, Val.int 0])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (arg0) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt1 rt3 rt4 rt5 rt7 rt9 k_1 arg1 fn2 dv6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hcall_0 hp_12
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_fix_missing_locations_L246_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt5 rt7 rt9 k_1 arg1 fn2 dv6 arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt12 : Rt) (rt18 : Rt) (rt24 : Rt) (rt30 : Rt) (rt36 : Rt) (rt44 : Rt) (rt52 : Rt) (rt60 : Rt) (rt66 : Rt) (rt71 : Rt) (rt84 : Rt) (rt99 : Rt) (rt101 : Rt) (rt103 : Rt) (rt114 : Rt) (rt121 : Rt) (rt123 : Rt) (k_1 : Val) (k_6 : Val) (k_11 : Val) (k_15 : Val) (k_20 : Val) (k_24 : Val) (k_28 : Val) (k_39 : Val) (k_40 : Val) (k_41 : Val) (k_42 : Val) (k_43 : Val) (mod1 : Val) (mod3 : Val) (m6 : Val) (a9 : Val) (callkw11 : Val) (m14 : Val) (callkw17 : Val) (m20 : Val) (callkw23 : Val) (m26 : Val) (callkw29 : Val) (m32 : Val) (callkw35 : Val) (m38 : Val) (g40 : Val) (callkw43 : Val) (m46 : Val) (g48 : Val) (callkw51 : Val) (m54 : Val) (g56 : Val) (callkw59 : Val) (m62 : Val) (callkw65 : Val) (m68 : Val) (arg0 : Val) (call70 : Val) (a73 : Val) (a77 : Val) (a79 : Val) (m81 : Val) (call83 : Val) (a86 : Val) (g89 : Val) (a92 : Val) (a94 : Val) (a96 : Val) (callkw98 : Val) (mod100 : Val) (impv102 : Val) (g104 : Val) (g106 : Val) (a109 : Val) (a111 : Val) (callkw113 : Val) (a116 : Val) (a118 : Val) (callkw120 : Val) (call122 : Val) (kw10 : List String) (kw16 : List String) (kw22 : List String) (kw28 : List String) (kw34 : List String) (kw42 : List String) (kw50 : List String) (kw58 : List String) (kw64 : List String) (kw97 : List String) (kw112 : List String) (kw119 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_main_L663_code k_1 k_6 k_11 k_15 k_20 k_24 k_28 k_39 k_40 k_41 k_42 k_43)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "argparse" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "sys" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt4) (mod1) "ArgumentParser" (m6)) →
    (ConcreteAttrRead2 (rt4) (mod1) "ArgumentDefaultsHelpFormatter" (a9)) →
    (kwNames (k_1) (rt4) = .ok kw10 (rt4)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [a9])) (kw10) (rt4) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt12) (callkw11) "add_argument" (m14)) →
    (kwNames (k_6) (rt12) = .ok kw16 (rt12)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "infile", .str "?", .str "-", .str "the file to parse; defaults to `stdin`"])) (kw16) (rt12) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    (ConcreteMethodRead (rt18) (callkw11) "add_argument" (m20)) →
    (kwNames (k_11) (rt18) = .ok kw22 (rt18)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.str "-m", .str "--mode", .str "exec", k_43, .str "specify what kind of code must be parsed"])) (kw22) (rt18) (rt24) (callkw23)) →
    (rt24.pendingExc = .null) →
    (ConcreteMethodRead (rt24) (callkw11) "add_argument" (m26)) →
    (kwNames (k_15) (rt24) = .ok kw28 (rt24)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [.str "--no-type-comments", .bool true, .str "store_false", .str "don't add information about type comments"])) (kw28) (rt24) (rt30) (callkw29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (callkw11) "add_argument" (m32)) →
    (kwNames (k_20) (rt30) = .ok kw34 (rt30)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [.str "-a", .str "--include-attributes", .str "store_true", .str "include attributes such as line numbers and column offsets"])) (kw34) (rt30) (rt36) (callkw35)) →
    (rt36.pendingExc = .null) →
    (ConcreteMethodRead (rt36) (callkw11) "add_argument" (m38)) →
    (ConcreteGlobalRead (rt36) f "int" (g40)) →
    (kwNames (k_24) (rt36) = .ok kw42 (rt36)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [.str "-i", .str "--indent", g40, Val.int 3, .str "indentation of nodes (number of spaces)"])) (kw42) (rt36) (rt44) (callkw43)) →
    (rt44.pendingExc = .null) →
    (ConcreteMethodRead (rt44) (callkw11) "add_argument" (m46)) →
    (ConcreteGlobalRead (rt44) f "str" (g48)) →
    (kwNames (k_28) (rt44) = .ok kw50 (rt44)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [.str "--feature-version", g48, .none, .str "VERSION", .str "Python version in the format `3.x` (for example, `3.10`)"])) (kw50) (rt44) (rt52) (callkw51)) →
    (rt52.pendingExc = .null) →
    (ConcreteMethodRead (rt52) (callkw11) "add_argument" (m54)) →
    (ConcreteGlobalRead (rt52) f "int" (g56)) →
    (kwNames (k_28) (rt52) = .ok kw58 (rt52)) →
    (ConcreteExtCall2 ext (m54) ((withSelf (.null) [.str "-O", .str "--optimize", g56, .int (-1), .str "LEVEL", .str "optimization level for parser"])) (kw58) (rt52) (rt60) (callkw59)) →
    (rt60.pendingExc = .null) →
    (ConcreteMethodRead (rt60) (callkw11) "add_argument" (m62)) →
    (kwNames (k_15) (rt60) = .ok kw64 (rt60)) →
    (ConcreteExtCall2 ext (m62) ((withSelf (.null) [.str "--show-empty", .bool false, .str "store_true", .str "show empty lists and fields in dump output"])) (kw64) (rt60) (rt66) (callkw65)) →
    (rt66.pendingExc = .null) →
    (ConcreteMethodRead (rt66) (callkw11) "parse_args" (m68)) →
    (ConcreteExtCall2 ext (m68) ((withSelf (.null) [arg0])) ([]) (rt66) (rt71) (call70)) →
    (rt71.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteAttrRead2 (rt71) (call70) "infile" (a73)) →
    (ConcreteCompare 88 (a73) (.str "-") (.bool true)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt71) (mod3) "stdin" (a77)) →
    (ConcreteAttrRead2 (rt71) (a77) "buffer" (a79)) →
    (ConcreteMethodRead (rt71) (a79) "read" (m81)) →
    (ConcreteExtCall2 ext (m81) ((withSelf (.null) [])) ([]) (rt71) (rt84) (call83)) →
    (rt84.pendingExc = .null) →
    (5 < f.fast.size) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt84) (call70) "feature_version" (a86)) →
    (ConcreteTruthy (rt84) (a86) false) →
    (ConcreteGlobalRead (rt84) f "parse" (g89)) →
    (((call83 : Val) == Val.null) = false) →
    (ConcreteAttrRead2 (rt84) (call70) "mode" (a92)) →
    (ConcreteAttrRead2 (rt84) (call70) "no_type_comments" (a94)) →
    (ConcreteAttrRead2 (rt84) (call70) "optimize" (a96)) →
    (kwNames (k_39) (rt84) = .ok kw97 (rt84)) →
    (ConcreteExtCall2 ext (g89) ((withSelf (.null) [call83, .str "<stdin>", a92, a94, .none, a96])) (kw97) (rt84) (rt99) (callkw98)) →
    (rt99.pendingExc = .null) →
    (10 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "_colorize" (k_40) (Val.int 0) (rt99) (rt101) (mod100)) →
    (ConcreteExtIsLazyImport ext (mod100) (rt101) (rt101) false) →
    (ConcreteExtImportFrom ext (mod100) "can_colorize" (rt101) (rt103) (impv102)) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead (rt103) f "print" (g104)) →
    (ConcreteGlobalRead (rt103) f "dump" (g106)) →
    (ConcreteAttrRead2 (rt103) (call70) "include_attributes" (a109)) →
    (ConcreteAttrRead2 (rt103) (mod3) "stdout" (a111)) →
    (kwNames (k_41) (rt103) = .ok kw112 (rt103)) →
    (ConcreteExtCall2 ext (impv102) ((withSelf (.null) [a111])) (kw112) (rt103) (rt114) (callkw113)) →
    (rt114.pendingExc = .null) →
    (ConcreteAttrRead2 (rt114) (call70) "indent" (a116)) →
    (ConcreteAttrRead2 (rt114) (call70) "show_empty" (a118)) →
    (kwNames (k_42) (rt114) = .ok kw119 (rt114)) →
    (ConcreteExtCall2 ext (g106) ((withSelf (.null) [callkw98, a109, callkw113, a116, a118])) (kw119) (rt114) (rt121) (callkw120)) →
    (rt121.pendingExc = .null) →
    (ConcreteExtCall2 ext (g104) ((withSelf (.null) [callkw120])) ([]) (rt121) (rt123) (call122)) →
    (rt123.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 156) f none rt = .ok (.none) { rt123 with pyRecursionRemaining := (rt123).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt2 rt4 rt12 rt18 rt24 rt30 rt36 rt44 rt52 rt60 rt66 rt71 rt84 rt99 rt101 rt103 rt114 rt121 rt123 k_1 k_6 k_11 k_15 k_20 k_24 k_28 k_39 k_40 k_41 k_42 k_43 mod1 mod3 m6 a9 callkw11 m14 callkw17 m20 callkw23 m26 callkw29 m32 callkw35 m38 g40 callkw43 m46 g48 callkw51 m54 g56 callkw59 m62 callkw65 m68 arg0 call70 a73 a77 a79 m81 call83 a86 g89 a92 a94 a96 callkw98 mod100 impv102 g104 g106 a109 a111 callkw113 a116 a118 callkw120 call122 kw10 kw16 kw22 kw28 kw34 kw42 kw50 kw58 kw64 kw97 kw112 kw119 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 him_3 hp_4 hgm_5 hga_6 hp_7 hcall_0 hp_11 hp_12 hgm_13 hp_14 hcall_1 hp_18 hgm_19 hp_20 hcall_2 hp_24 hgm_25 hp_26 hcall_3 hp_30 hgm_31 hp_32 hcall_4 hp_36 hgm_37 hlg_38 hp_39 hcall_5 hp_43 hgm_44 hlg_45 hp_46 hcall_6 hp_50 hgm_51 hlg_52 hp_53 hcall_7 hp_57 hgm_58 hp_59 hcall_8 hp_63 hgm_64 hcall_9 hp_68 hp_69 hga_70 hcm_71 hp_72 hga_73 hga_74 hgm_75 hcall_10 hp_79 hp_80 hp_81 hga_82 htr_83 hlg_84 hp_85 hga_86 hga_87 hga_88 hp_89 hcall_11 hp_93 hp_94 him_95 hlz_96 hif_97 hp_98 hlg_99 hlg_100 hga_101 hga_102 hp_103 hcall_12 hp_107 hga_108 hga_109 hp_110 hcall_13 hp_114 hcall_14 hp_118
  let rt5 := rt4
  let rt8 := rt5
  let rt13 := rt12
  let rt19 := rt18
  let rt25 := rt24
  let rt31 := rt30
  let rt37 := rt36
  let rt41 := rt37
  let rt45 := rt44
  let rt49 := rt45
  let rt53 := rt52
  let rt57 := rt53
  let rt61 := rt60
  let rt67 := rt66
  let rt72 := rt71
  let rt74 := rt72
  let rt76 := rt74
  let rt78 := rt76
  let rt80 := rt78
  let rt85 := rt84
  let rt88 := rt85
  let rt90 := rt88
  let rt91 := rt90
  let rt93 := rt91
  let rt95 := rt93
  let rt105 := rt103
  let rt107 := rt105
  let rt108 := rt107
  let rt110 := rt108
  let rt115 := rt114
  let rt117 := rt115
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_main_L663_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt12 rt13 rt18 rt19 rt24 rt25 rt30 rt31 rt36 rt37 rt41 rt44 rt45 rt49 rt52 rt53 rt57 rt60 rt61 rt66 rt67 rt71 rt72 rt74 rt76 rt78 rt80 rt84 rt85 rt88 rt90 rt91 rt93 rt95 rt99 rt101 rt103 rt105 rt107 rt108 rt110 rt114 rt115 rt117 rt121 rt123 k_1 k_6 k_11 k_15 k_20 k_24 k_28 k_39 k_40 k_41 k_42 k_43 mod1 mod3 m6 .null a9 callkw11 m14 .null callkw17 m20 .null callkw23 m26 .null callkw29 m32 .null callkw35 m38 .null g40 callkw43 m46 .null g48 callkw51 m54 .null g56 callkw59 m62 .null callkw65 m68 .null arg0 call70 a73 a77 a79 m81 .null call83 a86 g89 a92 a94 a96 callkw98 mod100 impv102 g104 g106 a109 a111 callkw113 a116 a118 callkw120 call122 kw10 kw16 kw22 kw28 kw34 kw42 kw50 kw58 kw64 kw97 kw112 kw119
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) hp_20 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) hp_26 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) hp_32 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) hp_39 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (concrete_loadGlobal_of_read _ _ _ _ hlg_45) hp_46 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_50 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (concrete_loadGlobal_of_read _ _ _ _ hlg_52) hp_53 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_57 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_58) hp_59 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_63 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_64) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_68 hp_69 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_70) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_71) hp_72 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_73) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_74) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_75) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_79 hp_80 hp_81 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_82) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_83) (concrete_loadGlobal_of_read _ _ _ _ hlg_84) hp_85 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_86) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_87) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_88) hp_89 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_93 hp_94 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_95 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_96) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_97) hp_98 (concrete_loadGlobal_of_read _ _ _ _ hlg_99) (concrete_loadGlobal_of_read _ _ _ _ hlg_100) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_101) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_102) hp_103 (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_107 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_108) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_109) hp_110 (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_114 (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_118

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (k_2 : Val) (g1 : Val) (arg5 : Val) (arg3 : Val) (arg4 : Val) (g7 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg6 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_parse_L26_code k_2)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PyCF_ONLY_AST" (g1)) →
    (7 < f.fast.size) →
    (ConcreteCompare 148 (arg5) (Val.int 0) (.bool false)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) false) →
    ((arg4 : Val) = Val.none) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "compile" (g7)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, arg1, arg2, g1, .int (-1), arg5, arg6])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt11 k_2 g1 arg5 arg3 arg4 g7 arg0 arg1 arg2 arg6 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hp_8 hcm_9 htr_10 hp_11 hp_12 hlg_13 hp_14 hcall_0 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_ast_py_parse_L26_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt11 k_2 g1 arg5 arg3 arg4 g7 arg0 arg1 arg2 arg6 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) hp_14 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt9 : Rt) (rt12 : Rt) (k_3 : Val) (k_10 : Val) (mod1 : Val) (arg0 : Val) (m6 : Val) (fmt8 : Val) (callkw11 : Val) (g13 : Val) (a16 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio___init___py___getattr___L51_code k_3 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (arg0) (.str "AbstractEventLoopPolicy") (.bool true)) →
    (ConcreteMethodRead (rt2) (mod1) "_deprecated" (m6)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) (rt2) (rt9) (fmt8)) →
    (kwNames (k_3) (rt9) = .ok kw10 (rt9)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str (String.join (([Val.str "asyncio.", fmt8] : List Val).map fun | Val.str sv => sv | _ => "")), k_10])) (kw10) (rt9) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "events" (g13)) →
    (ConcreteAttrRead2 (rt12) (g13) "_AbstractEventLoopPolicy" (a16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (a16) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt2 rt9 rt12 k_3 k_10 mod1 arg0 m6 fmt8 callkw11 g13 a16 kw10 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hcm_3 hgm_4 hp_5 hfm_6 hp_7 hcall_0 hp_11 hlg_12 hga_13
  let rt3 := rt2
  let rt5 := rt3
  let rt14 := rt12
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio___init___py___getattr___L51_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt12 rt14 rt15 k_3 k_10 mod1 arg0 m6 .null fmt8 callkw11 g13 a16 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio___main___py_AsyncIOInteractiveConsole___init___L26_code k_1)) →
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
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio___main___py_AsyncIOInteractiveConsole___init___L26_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt12 : Rt) (rt13 : Rt) (rt15 : Rt) (rt16 : Rt) (rt18 : Rt) (rt25 : Rt) (rt30 : Rt) (rt32 : Rt) (rt37 : Rt) (k_0 : Val) (k_1 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (g4 : Val) (a7 : Val) (m9 : Val) (call11 : Val) (fn14 : Val) (dv17 : Val) (a20 : Val) (m22 : Val) (dv24 : Val) (a27 : Val) (callkw29 : Val) (dv31 : Val) (m34 : Val) (call36 : Val) (kw28 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio___main___py_AsyncIOInteractiveConsole_runcode_L33_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "concurrent" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "futures" (a7)) →
    (ConcreteMethodRead (rt3) (a7) "Future" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt3) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (cellSet (Val.ref (rt2).heap.size) (call11) (rt12) = .ok () rt13) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt13 with heap := (rt13).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref (rt2).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn14 rt15) →
    ((setFuncAttrBody 8 (.ref (rt13).heap.size) (fn14) : RM Unit) (rt15) = .ok () rt16) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt16) = .ok dv17 rt18) →
    ((dv17 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt18) (dv17) "loop" (a20)) →
    (ConcreteMethodRead (rt18) (a20) "call_soon_threadsafe" (m22)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt18) = .ok dv24 rt25) →
    ((dv24 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt25) (dv24) "context" (a27)) →
    (kwNames (k_1) (rt25) = .ok kw28 (rt25)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [fn14, a27])) (kw28) (rt25) (rt30) (callkw29)) →
    (rt30.pendingExc = .null) →
    (cellGet (Val.ref (rt2).heap.size) (rt30) = .ok dv31 rt32) →
    ((dv31 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt32) (dv31) "result" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (call36) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt1 rt2 rt3 rt12 rt13 rt15 rt16 rt18 rt25 rt30 rt32 rt37 k_0 k_1 arg0 arg1 arg4 g4 a7 m9 call11 fn14 dv17 a20 m22 dv24 a27 callkw29 dv31 m34 call36 kw28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 hga_10 hgm_11 hcall_0 hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 hga_22 hgm_23 hp_24 hp_25 hga_26 hp_27 hcall_1 hp_31 hp_32 hp_33 hgm_34 hcall_2 hp_38
  let rt5 := rt3
  let rt6 := rt5
  let rt8 := rt6
  let rt19 := rt18
  let rt21 := rt19
  let rt26 := rt25
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio___main___py_AsyncIOInteractiveConsole_runcode_L33_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt8 rt12 rt13 rt15 rt16 rt18 rt19 rt21 rt25 rt26 rt30 rt32 rt33 rt37 k_0 k_1 arg0 arg1 arg4 g4 a7 m9 .null call11 fn14 dv17 a20 m22 .null dv24 a27 callkw29 dv31 m34 .null call36 kw28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 hp_17 hp_18 hp_19 hp_20 hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) hp_24 hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) hp_27 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_31 hp_32 hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_38

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py_Server__detach_L303_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_clients" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "discard" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "len" (g8)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_clients" (a11)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [a11])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteCompare 88 (call12) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt7 rt13 arg0 a2 m4 arg1 call6 g8 a11 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hlg_8 hga_9 hcall_1 hp_13 hcm_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py_Server__detach_L303_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt13 rt14 arg0 a2 m4 .null arg1 call6 g8 a11 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (g1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py__format_pipe_L82_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "subprocess" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "PIPE" (a4)) →
    (ConcreteCompare 88 (arg0) (a4) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.str "<pipe>") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P f rt arg0 g1 a4 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcm_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py__format_pipe_L82_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg0 g1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py__interleave_addrinfos_L161_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "collections" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py__interleave_addrinfos_L161_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py__set_nodelay_L194_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "family" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22f.w22f_Lib_asyncio_base_events_py__set_nodelay_L194_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt20 : Rt) (g1 : Val) (arg2 : Val) (call3 : Val) (arg1 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (arg4 : Val) (g15 : Val) (arg3 : Val) (g17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__check_sendfile_params_L996_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, .str "mode", .str "b"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteContains (rt4) (call3) (.str "b") true) →
    (ConcreteAttrRead2 (rt4) (arg1) "type" (a8)) →
    (ConcreteGlobalRead (rt4) f "socket" (g9)) →
    (ConcreteAttrRead2 (rt4) (g9) "SOCK_STREAM" (a12)) →
    (ConcreteCompare 88 (a8) (a12) (.bool true)) →
    ((arg4 : Val) = Val.none) →
    (ConcreteGlobalRead (rt4) f "isinstance" (g15)) →
    (ConcreteGlobalRead (rt4) f "int" (g17)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg3, g17])) ([]) (rt4) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) true) →
    (ConcreteCompare 18 (arg3) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt4 rt20 g1 arg2 call3 arg1 a8 g9 a12 arg4 g15 arg3 g17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hct_9 hga_10 hlg_11 hga_12 hcm_13 hp_14 hlg_15 hlg_16 hcall_1 hp_20 htr_21 hcm_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt18 := rt16
  let rt22 := rt20
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__check_sendfile_params_L996_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt11 rt13 rt16 rt18 rt20 rt22 rt23 g1 arg2 call3 arg1 a8 g9 a12 arg4 g15 arg3 g17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt17 : Rt) (rt23 : Rt) (rt28 : Rt) (rt34 : Rt) (rt39 : Rt) (rt43 : Rt) (rt47 : Rt) (rt49 : Rt) (rt59 : Rt) (arg1 : Val) (fmt1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (m14 : Val) (call16 : Val) (g18 : Val) (a21 : Val) (call22 : Val) (arg0 : Val) (m25 : Val) (call27 : Val) (g29 : Val) (a32 : Val) (call33 : Val) (m36 : Val) (call38 : Val) (res40 : Val) (fmt42 : Val) (res44 : Val) (fmt46 : Val) (a51 : Val) (g54 : Val) (a57 : Val) (call58 : Val) (cv3 : String) (cv48 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__getaddrinfo_debug_L910_code)) →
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
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (fmt1)) →
    (ConcreteExtRepr ext (arg2) (rt2) (rt4) (.str cv3)) →
    (7 < f.fast.size) →
    (ConcreteTruthy ({ rt4 with heap := (rt4).heap.push (.list ([.str (String.join (([fmt1, Val.str ":", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg3) false) →
    (ConcreteTruthy ({ rt4 with heap := (rt4).heap.push (.list ([.str (String.join (([fmt1, Val.str ":", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg4) false) →
    (ConcreteTruthy ({ rt4 with heap := (rt4).heap.push (.list ([.str (String.join (([fmt1, Val.str ":", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg5) false) →
    (ConcreteTruthy ({ rt4 with heap := (rt4).heap.push (.list ([.str (String.join (([fmt1, Val.str ":", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg6) false) →
    (ConcreteMethodRead ({ rt4 with heap := (rt4).heap.push (.list ([.str (String.join (([fmt1, Val.str ":", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (.str ", ") "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.ref (rt4).heap.size])) ([]) ({ rt4 with heap := (rt4).heap.push (.list ([.str (String.join (([fmt1, Val.str ":", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt17) f "logger" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "debug" (a21)) →
    (ConcreteExtCall2 ext (a21) ((withSelf (.null) [.str "Get address info %s", call16])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteMethodRead (rt23) (arg0) "time" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt28) f "socket" (g29)) →
    (ConcreteAttrRead2 (rt28) (g29) "getaddrinfo" (a32)) →
    (ConcreteExtCall2 ext (a32) ((withSelf (.null) [arg1, arg2, arg3, arg4, arg5, arg6])) ([]) (rt28) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt34) (arg0) "time" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [])) ([]) (rt34) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteBinOp2 (rt39) 10 (call38) (call27) (res40)) →
    (10 < f.fast.size) →
    (∀ sv, (call16 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call16) (.null) (rt39) (rt43) (fmt42)) →
    (ConcreteBinOp2 (rt43) 5 (res40) (.float (UInt64.ofNat 4652007308841189376)) (res44)) →
    (ConcreteExtFormat ext (res44) (.str ".3f") (rt43) (rt47) (fmt46)) →
    (ConcreteExtRepr ext (call33) (rt47) (rt49) (.str cv48)) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt49) (arg0) "slow_callback_duration" (a51)) →
    (ConcreteCompare 188 (res40) (a51) (.bool true)) →
    (ConcreteGlobalRead (rt49) f "logger" (g54)) →
    (ConcreteAttrRead2 (rt49) (g54) "info" (a57)) →
    (ConcreteExtCall2 ext (a57) ((withSelf (.null) [.str (String.join (([Val.str "Getting address info ", fmt42, Val.str " took ", fmt46, Val.str "ms: ", Val.str cv48] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt49) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 80) f none rt = .ok (call33) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt2 rt4 rt17 rt23 rt28 rt34 rt39 rt43 rt47 rt49 rt59 arg1 fmt1 arg2 arg3 arg4 arg5 arg6 m14 call16 g18 a21 call22 arg0 m25 call27 g29 a32 call33 m36 call38 res40 fmt42 res44 fmt46 a51 g54 a57 call58 cv3 cv48 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hfm_8 hrp_9 hp_10 htr_11 htr_12 htr_13 htr_14 hgm_15 hcall_0 hp_19 hp_20 hlg_21 hga_22 hcall_1 hp_26 hgm_27 hcall_2 hp_31 hp_32 hlg_33 hga_34 hcall_3 hp_38 hp_39 hgm_40 hcall_4 hp_44 hbo_45 hp_46 hp_47 hfm_48 hbo_49 hfm_50 hrp_51 hp_52 hga_53 hcm_54 hlg_55 hga_56 hcall_5 hp_60
  let rt6 := { rt4 with heap := (rt4).heap.push (.list ([.str (String.join (([fmt1, Val.str ":", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt19 := rt17
  let rt20 := rt19
  let rt24 := rt23
  let rt30 := rt28
  let rt31 := rt30
  let rt35 := rt34
  let rt41 := rt39
  let rt45 := rt43
  let rt50 := rt49
  let rt52 := rt50
  let rt55 := rt52
  let rt56 := rt55
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__getaddrinfo_debug_L910_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt19 rt20 rt23 rt24 rt28 rt30 rt31 rt34 rt35 rt39 rt41 rt43 rt45 rt47 rt49 rt50 rt52 rt55 rt56 rt59 arg1 fmt1 arg2 arg3 arg4 arg5 arg6 m14 .null call16 g18 a21 call22 arg0 m25 .null call27 g29 a32 call33 m36 .null call38 res40 fmt42 res44 fmt46 a51 g54 a57 call58 cv3 cv48
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_9) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 hp_39 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) hp_46 hp_47 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_48) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_50) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_51) hp_52 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_54) (concrete_loadGlobal_of_read _ _ _ _ hlg_55) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_56) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_60

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt17 : Rt) (rt23 : Rt) (rt24 : Rt) (rt30 : Rt) (rt31 : Rt) (rt42 : Rt) (rt48 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (a15 : Val) (call16 : Val) (g18 : Val) (a21 : Val) (call22 : Val) (g25 : Val) (a28 : Val) (call29 : Val) (g32 : Val) (a35 : Val) (a37 : Val) (a39 : Val) (callkw41 : Val) (g43 : Val) (a46 : Val) (call47 : Val) (kw40 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__run_forever_setup_L641_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_closed" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_check_running" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_set_coroutine_origin_tracking" (m12)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_debug" (a15)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteGlobalRead (rt17) f "sys" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "get_asyncgen_hooks" (a21)) →
    (ConcreteExtCall2 ext (a21) ((withSelf (.null) [])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_old_agen_hooks" (call22)) →
    (ConcreteGlobalRead (rt24) f "threading" (g25)) →
    (ConcreteAttrRead2 (rt24) (g25) "get_ident" (a28)) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [])) ([]) (rt24) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "_thread_id" (call29)) →
    (ConcreteGlobalRead (rt31) f "sys" (g32)) →
    (ConcreteAttrRead2 (rt31) (g32) "set_asyncgen_hooks" (a35)) →
    (ConcreteAttrRead2 (rt31) (arg0) "_asyncgen_firstiter_hook" (a37)) →
    (ConcreteAttrRead2 (rt31) (arg0) "_asyncgen_finalizer_hook" (a39)) →
    (kwNames (k_1) (rt31) = .ok kw40 (rt31)) →
    (ConcreteExtCall2 ext (a35) ((withSelf (.null) [a37, a39])) (kw40) (rt31) (rt42) (callkw41)) →
    (rt42.pendingExc = .null) →
    (ConcreteGlobalRead (rt42) f "events" (g43)) →
    (ConcreteAttrRead2 (rt42) (g43) "_set_running_loop" (a46)) →
    (ConcreteExtCall2 ext (a46) ((withSelf (.null) [arg0])) ([]) (rt42) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt5 rt10 rt17 rt23 rt24 rt30 rt31 rt42 rt48 k_1 arg0 m2 call4 m7 call9 m12 a15 call16 g18 a21 call22 g25 a28 call29 g32 a35 a37 a39 callkw41 g43 a46 call47 kw40 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hgm_11 hga_12 hcall_2 hp_16 hlg_17 hga_18 hcall_3 hp_22 hsa_23 hlg_24 hga_25 hcall_4 hp_29 hsa_30 hlg_31 hga_32 hga_33 hga_34 hp_35 hcall_5 hp_39 hlg_40 hga_41 hcall_6 hp_45
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt14 := rt11
  let rt19 := rt17
  let rt20 := rt19
  let rt26 := rt24
  let rt27 := rt26
  let rt33 := rt31
  let rt34 := rt33
  let rt36 := rt34
  let rt38 := rt36
  let rt44 := rt42
  let rt45 := rt44
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__run_forever_setup_L641_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt14 rt17 rt19 rt20 rt23 rt24 rt26 rt27 rt30 rt31 rt33 rt34 rt36 rt38 rt42 rt44 rt45 rt48 k_1 arg0 m2 .null call4 m7 .null call9 m12 .null a15 call16 g18 a21 call22 g25 a28 call29 g32 a35 a37 a39 callkw41 g43 a46 call47 kw40
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) hp_35 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_45

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__run_once_L1990_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__run_once_L1990_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__set_coroutine_origin_tracking_L2076_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "bool" (g5)) →
    (ConcreteAttrRead2 (rt4) (arg0) "_coroutine_origin_tracking_enabled" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 88 (call3) (call9) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt4 rt10 g1 arg1 call3 g5 arg0 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hlg_7 hga_8 hcall_1 hp_12 hcm_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop__set_coroutine_origin_tracking_L2076_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt11 g1 arg1 call3 g5 arg0 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_10 : Val) (k_11 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop_default_exception_handler_L1851_code k_10 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 k_10 k_11 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop_default_exception_handler_L1851_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_10 k_11 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop_run_until_complete_L688_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_check_closed" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_BaseEventLoop_run_until_complete_L688_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_Server_abort_clients_L361_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_clients" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_Server_abort_clients_L361_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_Server_close_clients_L357_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_clients" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_events_py_Server_close_clients_L357_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt16 : Rt) (rt18 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (fn7 : Val) (res11 : Val) (res13 : Val) (call15 : Val) (fmt17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_futures_py__format_callbacks_L24_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (call3) true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt4) = .ok fn7 rt8) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call3) (Val.int 1) (.bool true)) →
    (ConcreteBinOp2 (rt8) 26 (arg0) (Val.int 0) (res11)) →
    (ConcreteBinOp2 (rt8) 26 (res11) (Val.int 0) (res13)) →
    (ConcreteExtCall2 ext (fn7) ((withSelf (.null) [res13])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ sv, (call15 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call15) (.null) (rt16) (rt18) (fmt17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.str (String.join (([Val.str "cb=[", fmt17, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt4 rt8 rt16 rt18 k_1 g1 arg0 call3 fn7 res11 res13 call15 fmt17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7 hp_8 hp_9 hcm_10 hbo_11 hbo_12 hcall_1 hp_16 hp_17 hp_18 hfm_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_futures_py__format_callbacks_L24_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 k_1 g1 arg0 call3 fn7 res11 res13 call15 fmt17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) hp_8 hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 hp_18 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_19)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt15 : Rt) (rt17 : Rt) (m2 : Val) (g4 : Val) (arg0 : Val) (call6 : Val) (call8 : Val) (a11 : Val) (a13 : Val) (fmt14 : Val) (fmt16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_futures_py__future_repr_L65_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str " ") "join" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_future_repr_info" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "__class__" (a11)) →
    (ConcreteAttrRead2 (rt9) (a11) "__name__" (a13)) →
    (∀ sv, (a13 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a13) (.null) (rt9) (rt15) (fmt14)) →
    (∀ sv, (call8 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call8) (.null) (rt15) (rt17) (fmt16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.str (String.join (([Val.str "<", fmt14, Val.str " ", fmt16, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt7 rt9 rt15 rt17 m2 g4 arg0 call6 call8 a11 a13 fmt14 fmt16 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 hcall_1 hp_10 hp_11 hga_12 hga_13 hp_14 hfm_15 hp_16 hfm_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_futures_py__future_repr_L65_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt15 rt17 m2 .null g4 arg0 call6 call8 a11 a13 fmt14 fmt16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_15) hp_16 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_17)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (g10 : Val) (a15 : Val) (a19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_futures_py__future_repr_info_L44_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_state" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "lower" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }) (arg0) "_state" (a9)) →
    (ConcreteGlobalRead ({ rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }) f "_FINISHED" (g10)) →
    (ConcreteCompare 88 (a9) (g10) (.bool false)) →
    (ConcreteAttrRead2 ({ rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }) (arg0) "_callbacks" (a15)) →
    (ConcreteTruthy ({ rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }) (a15) false) →
    (ConcreteAttrRead2 ({ rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }) (arg0) "_source_traceback" (a19)) →
    (ConcreteTruthy ({ rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }) (a19) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.ref (rt7).heap.size) { { rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) } with pyRecursionRemaining := ({ rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 a9 g10 a15 a19 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hlg_9 hcm_10 hga_11 htr_12 hga_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := { rt7 with heap := (rt7).heap.push (.list ([call6] : List Val).toArray) }
  let rt11 := rt8
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt18 := rt17
  let rt21 := rt18
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_futures_py__future_repr_info_L44_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt12 rt14 rt17 rt18 rt21 arg0 a2 m4 .null call6 a9 g10 a15 a19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_9 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___init___L15_code k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (13 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt4 k_9 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___init___L15_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_9 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt19 : Rt) (rt26 : Rt) (rt33 : Rt) (rt40 : Rt) (rt48 : Rt) (rt50 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a10 : Val) (a12 : Val) (a14 : Val) (m16 : Val) (call18 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (a28 : Val) (m30 : Val) (call32 : Val) (a35 : Val) (m37 : Val) (call39 : Val) (m42 : Val) (m45 : Val) (call47 : Val) (call49 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___repr___L58_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_closed" (a6)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (a6) false) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_pid" (a10)) →
    ((a10 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_returncode" (a12)) →
    ((a12 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (arg0) "_pid" (a14)) →
    ((a14 : Val) = Val.none) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.str "not started"])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([a4] : List Val).toArray) }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg0) "_pipes" (a21)) →
    (ConcreteMethodRead (rt19) (a21) "get" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [Val.int 0])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call25 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt26) (arg0) "_pipes" (a28)) →
    (ConcreteMethodRead (rt26) (a28) "get" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [Val.int 1])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt33) (arg0) "_pipes" (a35)) →
    (ConcreteMethodRead (rt33) (a35) "get" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [Val.int 2])) ([]) (rt33) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (4 < f.fast.size) →
    ((call32 : Val) = Val.none) →
    ((call39 : Val) = Val.none) →
    (ConcreteMethodRead (rt40) (.str "<{}>") "format" (m42)) →
    (ConcreteMethodRead (rt40) (.str " ") "join" (m45)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt40) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [call47])) ([]) (rt48) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (call49) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt19 rt26 rt33 rt40 rt48 rt50 arg0 a2 a4 a6 a10 a12 a14 m16 call18 a21 m23 call25 a28 m30 call32 a35 m37 call39 m42 m45 call47 call49 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 htr_5 hga_6 hp_7 hga_8 hp_9 hga_10 hp_11 hgm_12 hcall_0 hp_16 hga_17 hgm_18 hcall_1 hp_22 hp_23 hp_24 hga_25 hgm_26 hcall_2 hp_30 hp_31 hga_32 hgm_33 hcall_3 hp_37 hp_38 hp_39 hp_40 hgm_41 hgm_42 hcall_4 hp_46 hcall_5 hp_50
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := { rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt20 := rt19
  let rt22 := rt20
  let rt27 := rt26
  let rt29 := rt27
  let rt34 := rt33
  let rt36 := rt34
  let rt41 := rt40
  let rt44 := rt41
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport___repr___L58_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt9 rt11 rt13 rt15 rt19 rt20 rt22 rt26 rt27 rt29 rt33 rt34 rt36 rt40 rt41 rt44 rt48 rt50 arg0 a2 a4 a6 a10 a12 a14 m16 .null call18 a21 m23 .null call25 a28 m30 .null call32 a35 m37 .null call39 m42 .null m45 .null call47 call49
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 hp_31 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37 hp_38 hp_39 hp_40 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_41) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_46 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_50

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__call_connection_lost_L288_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_protocol" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "connection_lost" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_loop" (.none)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_proc" (.none)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_protocol" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt7 rt8 rt9 rt10 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8 hsa_9 hsa_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__call_connection_lost_L288_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt9 rt10 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__pipe_connection_lost_L234_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_call" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_protocol" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "pipe_connection_lost" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a7, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (arg0) "_try_finish" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt9 rt14 arg0 m2 a5 a7 arg1 arg2 call8 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hga_4 hga_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__pipe_connection_lost_L234_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt10 rt14 arg0 m2 .null a5 a7 arg1 arg2 call8 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (a5 : Val) (a7 : Val) (arg1 : Val) (arg2 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__pipe_data_received_L238_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_call" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_protocol" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "pipe_data_received" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a7, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt9 arg0 m2 a5 a7 arg1 arg2 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hga_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__pipe_data_received_L238_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 arg0 m2 .null a5 a7 arg1 arg2 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__process_exited_L241_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteExtCall2Err ext (.cls "AssertionError") ((withSelf (arg1) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport__process_exited_L241_wp.1) P (concreteOMExt2 P ext) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2Err_methodParts hcall_0 _) (concreteExtCall2Err_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_err P ext ctx hcall_0)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_kill_L162_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_proc" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_proc" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "kill" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 a7 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hgm_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_kill_L162_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 arg0 m2 .null call4 a7 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_terminate_L158_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check_proc" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_proc" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "terminate" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 a7 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hga_6 hgm_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_BaseSubprocessTransport_terminate_L158_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 arg0 m2 .null call4 a7 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_ReadSubprocessPipeProto_data_received_L326_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proc" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_pipe_data_received" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fd" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a7, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt9 arg0 a2 m4 a7 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_ReadSubprocessPipeProto_data_received_L326_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 arg0 a2 m4 .null a7 arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_pause_writing_L316_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proc" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_protocol" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "pause_writing" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt9 arg0 a2 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22g.w22g_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_pause_writing_L316_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard182_bridge_count : Nat := 75
def shard182_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard182_bridge_thm : shard182_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-182"
    pyFile := "Lib/argparse.py"
    pyFns := ["libBridgesExt_shard_182"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (40 ok, 35 err; 37 pure, 38 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt182.lean"
    status := .proven
    prop := ``shard182_bridge_spec
    thm := some ``shard182_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt182
