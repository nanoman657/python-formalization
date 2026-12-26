import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17a
import PyLean.Bytecode.Wave17aa
import PyLean.Bytecode.Wave17ab
import PyLean.Bytecode.Wave17ac

/-!
PyLean.Tier2.LibBridgesExt85 — Auto-generated ConcreteBridgeExt2 Shards (Shard 85, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt85

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (m5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_configparser_py_Error___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "message" (arg1)) →
    (ConcreteGlobalRead (rt1) f "Exception" (g2)) →
    (ConcreteMethodRead (rt1) (g2) "__init__" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [arg0, arg1])) ([]) (rt1) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt1 rt8 arg1 arg0 g2 m5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hlg_3 hgm_4 hcall_0 hp_8
  let rt3 := rt1
  let rt4 := rt3
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_configparser_py_Error___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 arg1 arg0 g2 m5 .null call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_difflib_py_HtmlDiff___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_tabsize" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_wrapcolumn" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_linejunk" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_charjunk" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt1 rt2 rt3 rt4 arg1 arg0 arg2 arg3 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hsa_6 hsa_7 hsa_8
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_difflib_py_HtmlDiff___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 arg1 arg0 arg2 arg3 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_fractions_py_Fraction_from_decimal_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "decimal" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "Decimal" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt4) (rt6) f "isinstance" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 8 } (ev5) (rt6))
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 mod1 impv3 ev5 h0 hc hip hst hown hrec hexc him_0 hlz_1 hif_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_fractions_py_Fraction_from_decimal_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 mod1 impv3 ev5
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_1) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_2) hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_html_parser_py_HTMLParser___init___code)) →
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
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_html_parser_py_HTMLParser___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt17 : Rt) (rt19 : Rt) (rt23 : Rt) (cf2 : Val) (arg0 : Val) (g5 : Val) (g14 : Val) (dv16 : Val) (sup18 : Val) (sa20 : Val) (call22 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_html_parser_py_HTMLParser_reset_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "rawdata" (.str "")) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "lasttag" (.str "???")) →
    (ConcreteGlobalRead (rt4) f "interesting_normal" (g5)) →
    (ConcreteAttrWrite (rt4) (rt7) (arg0) "interesting" (g5)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "cdata_elem" (.none)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_support_cdata" (.bool true)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_escapable" (.bool true)) →
    (ConcreteAttrWrite ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) (rt11) (arg0) "_pending" (.ref (rt10).heap.size)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_pending_len" (Val.int 0)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_parse_threshold" (Val.int 1)) →
    (ConcreteGlobalRead (rt13) f "super" (g14)) →
    (cellGet (cf2) (rt13) = .ok dv16 rt17) →
    (dv16 ≠ .null) →
    (ConcreteExtCall2 ext (g14) ((if (45 &&& 2 != 0) || (g14 == .cls "super") then [dv16, arg0] else [])) ([]) (rt17) (rt19) (sup18)) →
    (ConcreteAttrRead2 (rt19) (sup18) "reset" (sa20)) →
    (ConcreteExtCall2 ext (sa20) ((withSelf (.null) [])) ([]) (rt19) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt3 rt4 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt17 rt19 rt23 cf2 arg0 g5 g14 dv16 sup18 sa20 call22 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hlg_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hsa_13 hlg_14 hp_15 hp_16 hcall_0 hga_18 hcall_1 hp_22
  let rt6 := rt4
  let rt15 := rt13
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_html_parser_py_HTMLParser_reset_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt4 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt15 rt17 rt19 rt21 rt23 cf2 arg0 g5 g14 dv16 sup18 sa20 call22 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) hp_15 hp_16 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_ipaddress_py_IPv6Address___eq___code)) →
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
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_ipaddress_py_IPv6Address___eq___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_ipaddress_py_IPv6Interface___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_ipaddress_py_IPv6Interface___str___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_ntpath_py_commonpath_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "tuple" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_ntpath_py_commonpath_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_ntpath_py_normcase_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_ntpath_py_normcase_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (arg4 : Val) (arg5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_statistics_py_covariance_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) }).heap.push (.cell (arg5)) }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 k_3 k_4 arg4 arg5 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_statistics_py_covariance_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 arg4 arg5 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_string___init___py_Template_is_valid_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "pattern" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_string___init___py_Template_is_valid_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (arg9 : Val) (arg10 : Val) (arg11 : Val) (arg12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_textwrap_py_TextWrapper___init___code)) →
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
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "width" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "initial_indent" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "subsequent_indent" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "expand_tabs" (arg4)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "replace_whitespace" (arg5)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "fix_sentence_endings" (arg6)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "break_long_words" (arg7)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "drop_whitespace" (arg8)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "break_on_hyphens" (arg9)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "tabsize" (arg10)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "max_lines" (arg11)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "placeholder" (arg12)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 28) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt12 arg1 arg0 arg2 arg3 arg4 arg5 arg6 arg7 arg8 arg9 arg10 arg11 arg12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hsa_13 hsa_14 hsa_15 hsa_16 hsa_17 hsa_18 hsa_19 hsa_20 hsa_21 hsa_22 hsa_23 hsa_24
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_textwrap_py_TextWrapper___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt12 arg1 arg0 arg2 arg3 arg4 arg5 arg6 arg7 arg8 arg9 arg10 arg11 arg12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_24)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_textwrap_py_indent_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (arg2 = .none) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "splitlines" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_textwrap_py_indent_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt10 : Rt) (arg2 : Val) (arg0 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg1 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_urllib_error_py_HTTPError___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "code" (arg2)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "msg" (arg3)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "hdrs" (arg4)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "fp" (arg5)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "filename" (arg1)) →
    (arg5 ≠ .none) →
    (ConcreteMethodRead (rt5) (arg0) "_HTTPError__super_init" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg5, arg4, arg1, arg2])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt10 arg2 arg0 arg3 arg4 arg5 arg1 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hp_11 hgm_12 hcall_0 hp_16
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_urllib_error_py_HTTPError___init___wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt10 arg2 arg0 arg3 arg4 arg5 arg1 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17a.w17a_Lib_urllib_error_py_URLError___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) (rt1) (arg0) "args" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "reason" (arg1)) →
    (arg2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt1 rt2 arg1 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hp_5
  have hw := (PyLean.Bytecode.Wave17a.w17a_Lib_urllib_error_py_URLError___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) hp_5

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (rt8 : Rt) (rt10 : Rt) (rt12 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (a5 : Val) (call6 : Val) (mp9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_policy" (arg1)) →
    (ConcreteGlobalRead (rt1) f "_threading" (g2)) →
    (ConcreteAttrRead2 (rt1) (g2) "RLock" (a5)) →
    (ConcreteExtCall2 ext (a5) ((withSelf (.null) [])) ([]) (rt1) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_cookies_lock" (call6)) →
    (mkDict (rt8) = .ok mp9 rt10) →
    (ConcreteAttrWrite (rt10) (rt12) (arg0) "_cookies" (mp9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt1 rt7 rt8 rt10 rt12 arg1 arg0 g2 a5 call6 mp9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10 hp_11 hsa_13
  let rt3 := rt1
  let rt4 := rt3
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt7 rt8 rt10 rt11 rt12 arg1 arg0 g2 a5 call6 mp9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) hp_11 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar__process_rfc2109_cookies_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar__process_rfc2109_cookies_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_clear_expired_cookies_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_cookies_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_clear_expired_cookies_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_clear_session_cookies_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_cookies_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_clear_session_cookies_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (arg3 : Val) (arg2 : Val) (arg1 : Val) (mp1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_clear_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg3 = .none) →
    (arg2 = .none) →
    (arg1 = .none) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "_cookies" (mp1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 rt4 arg3 arg2 arg1 mp1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hsa_9
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_clear_wp.2.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt4 arg3 arg2 arg1 mp1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_extract_cookies_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_debug" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_extract_cookies_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt28 : Rt) (rt35 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (arg1 : Val) (a11 : Val) (a15 : Val) (res16 : Val) (a19 : Val) (a23 : Val) (res24 : Val) (a27 : Val) (a30 : Val) (m32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_set_cookie_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cookies" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cookies_lock" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "acquire" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg1) "domain" (a11)) →
    (ConcreteContains (rt9) (a2) (a11) true) →
    (ConcreteAttrRead2 (rt9) (arg1) "domain" (a15)) →
    (ConcreteBinOp2 (rt9) 26 (a2) (a15) (res16)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg1) "path" (a19)) →
    (ConcreteContains (rt9) (res16) (a19) true) →
    (ConcreteAttrRead2 (rt9) (arg1) "path" (a23)) →
    (ConcreteBinOp2 (rt9) 26 (res16) (a23) (res24)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg1) "name" (a27)) →
    (ConcreteSetItem (rt9) (rt28) (res24) (a27) (arg1)) →
    (ConcreteAttrRead2 (rt28) (arg0) "_cookies_lock" (a30)) →
    (ConcreteMethodRead (rt28) (a30) "release" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt28) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt9 rt28 rt35 arg0 a2 a4 m6 call8 arg1 a11 a15 res16 a19 a23 res24 a27 a30 m32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hga_10 hct_11 hga_12 hbo_13 hp_14 hga_15 hct_16 hga_17 hbo_18 hp_19 hga_20 hsi_21 hga_22 hgm_23 hcall_1 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  let rt13 := rt10
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  let rt21 := rt18
  let rt22 := rt21
  let rt25 := rt22
  let rt26 := rt25
  let rt29 := rt28
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_CookieJar_set_cookie_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt13 rt14 rt17 rt18 rt21 rt22 rt25 rt26 rt28 rt29 rt31 rt35 arg0 a2 a4 m6 .null call8 arg1 a11 a15 res16 a19 a23 res24 a27 a30 m32 .null call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_27

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (a8 : Val) (res9 : Val) (a12 : Val) (a14 : Val) (cv15 : String) (cv17 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_Cookie___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "port" (a2)) →
    (a2 = .none) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "domain" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a4) (.str "") (res5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "path" (a8)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res5) (a8) (res9)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "value" (a12)) →
    (a12 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a14)) →
    (3 < f.fast.size) →
    (ConcreteExtStr ext (a14) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (.str cv15)) →
    (ConcreteExtStr ext (res9) (rt16) (rt18) (.str cv17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.str (String.join (([Val.str "<Cookie ", Val.str cv15, Val.str " for ", Val.str cv17, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt16 rt18 arg0 a2 a4 res5 a8 res9 a12 a14 cv15 cv17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3 hga_4 hbo_5 hga_6 hbo_7 hp_8 hga_9 hp_10 hga_11 hp_12 hst_13 hst_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_Cookie___str___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt13 rt16 rt18 arg0 a2 a4 res5 a8 res9 a12 a14 cv15 cv17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_13) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_14)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_is_blocked_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_blocked_domains" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_is_blocked_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_return_ok_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_debug" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_return_ok_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_set_allowed_domains_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_allowed_domains" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_set_allowed_domains_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_set_ok_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_debug" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_DefaultCookiePolicy_set_ok_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt15 : Rt) (rt17 : Rt) (rt19 : Rt) (rt24 : Rt) (rt31 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (a13 : Val) (call14 : Val) (mp16 : Val) (m21 : Val) (arg2 : Val) (arg3 : Val) (call23 : Val) (a26 : Val) (m28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_FileCookieJar_revert_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg1 ≠ .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cookies_lock" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "acquire" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "copy" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "deepcopy" (a11)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_cookies" (a13)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [a13])) ([]) (rt7) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (mkDict (rt15) = .ok mp16 rt17) →
    (ConcreteAttrWrite (rt17) (rt19) (arg0) "_cookies" (mp16)) →
    (ConcreteMethodRead (rt19) (arg0) "load" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrRead2 (rt24) (arg0) "_cookies_lock" (a26)) →
    (ConcreteMethodRead (rt24) (a26) "release" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [])) ([]) (rt24) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt7 rt15 rt17 rt19 rt24 rt31 arg1 arg0 a2 m4 call6 g8 a11 a13 call14 mp16 m21 arg2 arg3 call23 a26 m28 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hgm_6 hcall_0 hp_10 hlg_11 hga_12 hga_13 hcall_1 hp_17 hp_18 hp_19 hsa_21 hgm_22 hcall_2 hp_26 hga_27 hgm_28 hcall_3 hp_32
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := rt17
  let rt20 := rt19
  let rt25 := rt24
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_FileCookieJar_revert_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt15 rt17 rt18 rt19 rt20 rt24 rt25 rt27 rt31 arg1 arg0 a2 m4 .null call6 g8 a11 a13 call14 mp16 m21 .null arg2 arg3 call23 a26 m28 .null call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 hp_19 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_14 : Val) (k_18 : Val) (k_19 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_LWPCookieJar__really_load_code k_14 k_18 k_19)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "readline" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 k_14 k_18 k_19 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_LWPCookieJar__really_load_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_14 k_18 k_19 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt26 : Rt) (rt28 : Rt) (rt31 : Rt) (rt34 : Rt) (rt36 : Rt) (rt41 : Rt) (rt49 : Rt) (rt51 : Rt) (rt53 : Rt) (arg1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (g13 : Val) (a16 : Val) (res17 : Val) (g19 : Val) (a22 : Val) (res23 : Val) (call25 : Val) (call27 : Val) (sm29 : Val) (sself30 : Val) (sm32 : Val) (sself33 : Val) (call35 : Val) (m38 : Val) (call40 : Val) (m43 : Val) (arg0 : Val) (m46 : Val) (arg2 : Val) (arg3 : Val) (call48 : Val) (call50 : Val) (call52 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_LWPCookieJar_save_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg1 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fdopen" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "open" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "O_CREAT" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g13)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g13) "O_WRONLY" (a16)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 7 (a12) (a16) (res17)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g19)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g19) "O_TRUNC" (a22)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 7 (res17) (a22) (res23)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [arg1, res23, .int (384)])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [call25, .str "w"])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call27) (specialName 1) (rt28) (rt31) (some (sm29, sself30))) →
    (ConcreteExtLookupSpecial ext (call27) (specialName 0) (rt31) (rt34) (some (sm32, sself33))) →
    (ConcreteExtCall2 ext (sm32) ((withSelf (sself33) [])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt36) (call35) "write" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [.str "#LWP-Cookies-2.0\n"])) ([]) (rt36) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteMethodRead (rt41) (call35) "write" (m43)) →
    (ConcreteMethodRead (rt41) (arg0) "as_lwp_str" (m46)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [arg2, arg3])) ([]) (rt41) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [call48])) ([]) (rt49) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm29) ((withSelf (sself30) [.none, .none, .none])) ([]) (rt51) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt26 rt28 rt31 rt34 rt36 rt41 rt49 rt51 rt53 arg1 g1 a4 g5 a8 g9 a12 g13 a16 res17 g19 a22 res23 call25 call27 sm29 sself30 sm32 sself33 call35 m38 call40 m43 arg0 m46 arg2 arg3 call48 call50 call52 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hlg_7 hga_8 hlg_9 hga_10 hlg_11 hga_12 hbo_13 hlg_14 hga_15 hbo_16 hcall_0 hp_20 hcall_1 hp_24 hls_25 hls_26 hcall_2 hp_30 hp_31 hgm_32 hcall_3 hp_36 hgm_37 hgm_38 hcall_4 hp_42 hcall_5 hp_46 hcall_6 hp_50
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt21 := rt20
  let rt24 := rt21
  let rt37 := rt36
  let rt42 := rt41
  let rt45 := rt42
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_LWPCookieJar_save_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt15 rt18 rt20 rt21 rt24 rt26 rt28 rt31 rt34 rt36 rt37 rt41 rt42 rt45 rt49 rt51 rt53 arg1 g1 a4 g5 a8 g9 a12 g13 a16 res17 g19 a22 res23 call25 call27 sm29 sself30 sm32 sself33 call35 m38 .null call40 m43 .null arg0 m46 .null arg2 arg3 call48 call50 call52
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_20 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_25) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_42 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_50

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_8 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_MozillaCookieJar__really_load_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 k_8 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookiejar_py_MozillaCookieJar__really_load_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_8 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookies_py_Morsel___getstate___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_key" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookies_py_Morsel___getstate___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (arg1 : Val) (res1 : Val) (res3 : Val) (res5 : Val) (g7 : Val) (call9 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookies_py_Morsel___setstate___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (.str "key") (res1)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (.str "value") (res3)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (.str "coded_value") (res5)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_has_control_character" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [res1, res3, res5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteAttrWrite (rt10) (rt13) (arg0) "_key" (res1)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_value" (res3)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_coded_value" (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt10 rt13 rt14 rt15 arg1 res1 res3 res5 g7 call9 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hp_3 hbo_4 hp_5 hbo_6 hp_7 hlg_8 hcall_0 hp_12 htr_13 hsa_14 hsa_15 hsa_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookies_py_Morsel___setstate___wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 arg1 res1 res3 res5 g7 call9 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt19 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (arg0 : Val) (a7 : Val) (g10 : Val) (call12 : Val) (g16 : Val) (arg2 : Val) (arg3 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookies_py_Morsel_set_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "lower" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_reserved" (a7)) →
    (ConcreteContains (rt5) (a7) (call4) false) →
    (ConcreteGlobalRead (rt5) f "_is_legal_key" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteGlobalRead (rt13) f "_has_control_character" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt13) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteTruthy (rt19) (call18) false) →
    (ConcreteAttrWrite (rt19) (rt22) (arg0) "_key" (arg1)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "_value" (arg2)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "_coded_value" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt5 rt13 rt19 rt22 rt23 rt24 arg1 m2 call4 arg0 a7 g10 call12 g16 arg2 arg3 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hga_9 hct_10 hlg_11 hcall_1 hp_15 htr_16 hlg_17 hcall_2 hp_21 htr_22 hsa_23 hsa_24 hsa_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave17aa.w17aa_Lib_http_cookies_py_Morsel_set_wp.2.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt22 rt23 rt24 arg1 m2 .null call4 arg0 a7 g10 call12 g16 arg2 arg3 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_cookies_py_BaseCookie_js_output_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "warnings" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 k_3 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_cookies_py_BaseCookie_js_output_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt11 : Rt) (rt21 : Rt) (rt23 : Rt) (k_3 : Val) (mod1 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (g8 : Val) (call10 : Val) (a15 : Val) (m17 : Val) (callkw20 : Val) (cv22 : String) (kw19 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_cookies_py_Morsel__js_output_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "urllib.parse" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt2) (arg0) "OutputString" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_has_control_character" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [call6])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteAttrRead2 (rt11) (mod1) "parse" (a15)) →
    (ConcreteMethodRead (rt11) (a15) "quote" (m17)) →
    (kwNames (k_3) (rt11) = .ok kw19 (rt11)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [call6, .str "", .str "utf-8"])) (kw19) (rt11) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteExtStr ext (callkw20) (rt21) (rt23) (.str cv22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.str (String.join (([Val.str "\n        <script type=\"text/javascript\">\n        <!-- begin hiding\n        document.cookie = decodeURIComponent(\"", Val.str cv22, Val.str "\");\n        // end hiding -->\n        </script>\n        "] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt2 rt7 rt11 rt21 rt23 k_3 mod1 arg0 m4 arg1 call6 g8 call10 a15 m17 callkw20 cv22 kw19 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 htr_15 hga_16 hgm_17 hp_18 hcall_2 hp_22 hp_23 hst_24
  let rt3 := rt2
  let rt9 := rt7
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_cookies_py_Morsel__js_output_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt13 rt14 rt16 rt21 rt23 k_3 mod1 arg0 m4 .null arg1 call6 g8 call10 a15 m17 .null callkw20 cv22 kw19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) hp_18 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_24)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (arg2 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (cv1 : String) (cv8 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_cookies_py_Morsel_output_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtStr ext (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (.str cv1)) →
    (ConcreteMethodRead (rt2) (arg0) "OutputString" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtStr ext (call6) (rt7) (rt9) (.str cv8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.str (String.join (([Val.str cv1, Val.str " ", Val.str cv8] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt2 rt7 rt9 arg2 arg0 m4 arg1 call6 cv1 cv8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hst_3 hgm_4 hcall_0 hp_8 hst_9
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_cookies_py_Morsel_output_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 arg2 arg0 m4 .null arg1 call6 cv1 cv8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_9)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler__colorize_request_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "int" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "TypeError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ValueError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 rt7 rt9 ev1 g3 g5 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler__colorize_request_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 rt9 ev1 g3 g5
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (arg0 : Val) (m3 : Val) (call5 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler_handle_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "close_connection" (.bool true)) →
    (ConcreteMethodRead (rt1) (arg0) "handle_one_request" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "close_connection" (a8)) →
    (ConcreteTruthy (rt6) (a8) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt1 rt6 arg0 m3 call5 a8 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hgm_2 hcall_0 hp_6 hga_7 htr_8
  let rt2 := rt1
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler_handle_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt7 rt10 arg0 m3 .null call5 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt18 : Rt) (rt22 : Rt) (rt24 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg2 : Val) (arg0 : Val) (m11 : Val) (a14 : Val) (g15 : Val) (call17 : Val) (g19 : Val) (call21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler_log_request_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "HTTPStatus" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrWrite ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt9) (arg0) "_log_request_info" (.ref (rt6).heap.size)) →
    (ConcreteMethodRead (rt9) (arg0) "log_message" (m11)) →
    (ConcreteAttrRead2 (rt9) (arg0) "requestline" (a14)) →
    (ConcreteGlobalRead (rt9) f "str" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg1])) ([]) (rt9) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "str" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg2])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.str "\"%s\" %s %s", a14, call17, call21])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt6 rt9 rt18 rt22 rt24 g1 arg1 g3 call5 arg2 arg0 m11 a14 g15 call17 g19 call21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hsa_10 hgm_11 hga_12 hlg_13 hcall_1 hp_17 hlg_18 hcall_2 hp_22 hcall_3 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt9
  let rt13 := rt10
  let rt16 := rt13
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler_log_request_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt10 rt13 rt16 rt18 rt20 rt22 rt24 g1 arg1 g3 call5 arg2 arg0 m11 .null a14 g15 call17 g19 call21 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_7 : Val) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler_send_error_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "responses" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "KeyError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 rt5 rt7 k_7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_BaseHTTPRequestHandler_send_error_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (cf2 : Val) (mod3 : Val) (arg0 : Val) (ev5 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_HTTPSServer___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (9 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "ssl" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (8 < f.fast.size) →
    (ConcreteAttrWriteErr (rt4) (rt6) (arg0) "ssl" (mod3) (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 9 } (ev5) (rt6))
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt4 rt6 cf2 mod3 arg0 ev5 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 him_4 hp_5 hsae_6
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py_HTTPSServer___init___wp.1) P (concreteOMExt2 P ext) f rt rt4 rt6 cf2 mod3 arg0 ev5 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) hp_5 (fun ctx => concreteOMExt2_setAttr_of_err P ext ctx _ _ _ _ _ _ hsae_6)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py__make_server_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_get_best_family" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 k_0 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_http_server_py__make_server_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt8 : Rt) (arg3 : Val) (arg0 : Val) (g2 : Val) (m5 : Val) (arg1 : Val) (arg2 : Val) (arg4 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_SSL___init___code)) →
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
    (arg3 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "ssl_context" (arg3)) →
    (ConcreteGlobalRead (rt1) f "IMAP4" (g2)) →
    (ConcreteMethodRead (rt1) (g2) "__init__" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [arg0, arg1, arg2, arg4])) ([]) (rt1) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt1 rt8 arg3 arg0 g2 m5 arg1 arg2 arg4 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hlg_7 hgm_8 hcall_0 hp_12
  let rt3 := rt1
  let rt4 := rt3
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_SSL___init___wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 arg3 arg0 g2 m5 .null arg1 arg2 arg4 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt24 : Rt) (rt25 : Rt) (rt30 : Rt) (rt35 : Rt) (g1 : Val) (arg0 : Val) (mp6 : Val) (mp10 : Val) (m21 : Val) (call23 : Val) (m27 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call29 : Val) (m32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Debug" (g1)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "debug" (g1)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "state" (.str "LOGOUT")) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "literal" (.none)) →
    (mkDict (rt5) = .ok mp6 rt7) →
    (ConcreteAttrWrite (rt7) (rt9) (arg0) "tagged_commands" (mp6)) →
    (mkDict (rt9) = .ok mp10 rt11) →
    (ConcreteAttrWrite (rt11) (rt13) (arg0) "untagged_responses" (mp10)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "continuation_response" (.str "")) →
    (ConcreteAttrWrite ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) (rt15) (arg0) "_idle_responses" (.ref (rt14).heap.size)) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_idle_capture" (.bool false)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "is_readonly" (.bool false)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "tagnum" (Val.int 0)) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_tls_established" (.bool false)) →
    (ConcreteMethodRead (rt19) (arg0) "_mode_ascii" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) (rt25) (arg0) "_readbuf" (.ref (rt24).heap.size)) →
    (ConcreteMethodRead (rt25) (arg0) "open" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "_connect" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 55) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt3 rt4 rt5 rt7 rt9 rt11 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt24 rt25 rt30 rt35 g1 arg0 mp6 mp10 m21 call23 m27 arg1 arg2 arg3 call29 m32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hsa_5 hsa_6 hsa_7 hp_8 hsa_10 hp_11 hsa_13 hsa_14 hsa_15 hsa_16 hsa_17 hsa_18 hsa_19 hgm_20 hcall_0 hp_24 hsa_25 hgm_26 hcall_1 hp_30 hgm_31 hcall_2 hp_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt8 := rt7
  let rt12 := rt11
  let rt20 := rt19
  let rt26 := rt25
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt5 rt7 rt8 rt9 rt11 rt12 rt13 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt24 rt25 rt26 rt30 rt31 rt35 g1 arg0 mp6 mp10 m21 .null call23 m27 .null arg1 arg2 arg3 call29 m32 .null call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) hp_8 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) hp_11 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_24 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__fetch_parts_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "upper" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteContains (rt5) (k_1) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (arg1) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt5 k_1 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hct_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__fetch_parts_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 k_1 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt14 : Rt) (rt15 : Rt) (rt27 : Rt) (rt28 : Rt) (arg0 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g16 : Val) (a19 : Val) (g20 : Val) (g22 : Val) (a25 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__mode_ascii_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "utf8_enabled" (.bool false)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_encoding" (.str "ascii")) →
    (ConcreteGlobalRead (rt2) f "re" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "compile" (a6)) →
    (ConcreteGlobalRead (rt2) f "_Literal" (g7)) →
    (ConcreteGlobalRead (rt2) f "re" (g9)) →
    (ConcreteAttrRead2 (rt2) (g9) "ASCII" (a12)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [g7, a12])) ([]) (rt2) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "Literal" (call13)) →
    (ConcreteGlobalRead (rt15) f "re" (g16)) →
    (ConcreteAttrRead2 (rt15) (g16) "compile" (a19)) →
    (ConcreteGlobalRead (rt15) f "_Untagged_status" (g20)) →
    (ConcreteGlobalRead (rt15) f "re" (g22)) →
    (ConcreteAttrRead2 (rt15) (g22) "ASCII" (a25)) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [g20, a25])) ([]) (rt15) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "Untagged_status" (call26)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt1 rt2 rt14 rt15 rt27 rt28 arg0 g3 a6 g7 g9 a12 call13 g16 a19 g20 g22 a25 call26 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hlg_3 hga_4 hlg_5 hlg_6 hga_7 hcall_0 hp_11 hsa_12 hlg_13 hga_14 hlg_15 hlg_16 hga_17 hcall_1 hp_21 hsa_22
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt17 := rt15
  let rt18 := rt17
  let rt21 := rt18
  let rt23 := rt21
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__mode_ascii_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt10 rt11 rt14 rt15 rt17 rt18 rt21 rt23 rt24 rt27 rt28 arg0 g3 a6 g7 g9 a12 call13 g16 a19 g20 g22 a25 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt10 : Rt) (rt11 : Rt) (rt19 : Rt) (rt20 : Rt) (arg0 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (call9 : Val) (g12 : Val) (a15 : Val) (g16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__mode_utf8_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "utf8_enabled" (.bool true)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_encoding" (.str "utf-8")) →
    (ConcreteGlobalRead (rt2) f "re" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "compile" (a6)) →
    (ConcreteGlobalRead (rt2) f "_Literal" (g7)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [g7])) ([]) (rt2) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "Literal" (call9)) →
    (ConcreteGlobalRead (rt11) f "re" (g12)) →
    (ConcreteAttrRead2 (rt11) (g12) "compile" (a15)) →
    (ConcreteGlobalRead (rt11) f "_Untagged_status" (g16)) →
    (ConcreteExtCall2 ext (a15) ((withSelf (.null) [g16])) ([]) (rt11) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "Untagged_status" (call18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt1 rt2 rt10 rt11 rt19 rt20 arg0 g3 a6 g7 call9 g12 a15 g16 call18 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hlg_3 hga_4 hlg_5 hcall_0 hp_9 hsa_10 hlg_11 hga_12 hlg_13 hcall_1 hp_17 hsa_18
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  let rt13 := rt11
  let rt14 := rt13
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__mode_utf8_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt10 rt11 rt13 rt14 rt17 rt19 rt20 arg0 g3 a6 g7 call9 g12 a15 g16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__refresh_capabilities_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "untagged_responses" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (.str "CAPABILITY") false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_capabilities" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt9 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hct_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4__refresh_capabilities_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_simple_command" (ev1)) →
    (ConcreteAttrWrite (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) (rt3) (arg0) "state" (.str "AUTH")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt3) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt3)).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 rt3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_close_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt9 : Rt) (arg1 : Val) (arg2 : Val) (arg0 : Val) (m4 : Val) (a7 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_login_cram_md5_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "user" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "password" (arg2)) →
    (ConcreteMethodRead (rt2) (arg0) "authenticate" (m4)) →
    (ConcreteAttrRead2 (rt2) (arg0) "_CRAM_MD5_AUTH" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "CRAM-MD5", a7])) ([]) (rt2) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt1 rt2 rt9 arg1 arg2 arg0 m4 a7 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hgm_5 hga_6 hcall_0 hp_10
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_login_cram_md5_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt6 rt9 arg1 arg2 arg0 m4 .null a7 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_logout_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "state" (.str "LOGOUT") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_logout_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt8 : Rt) (rt15 : Rt) (rt16 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (m4 : Val) (arg3 : Val) (call6 : Val) (a10 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_open_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "host" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "port" (arg2)) →
    (ConcreteMethodRead (rt2) (arg0) "_create_socket" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg3])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "sock" (call6)) →
    (ConcreteAttrRead2 (rt8) (arg0) "sock" (a10)) →
    (ConcreteMethodRead (rt8) (a10) "makefile" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "rb"])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "_imaplib_file" (call14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt1 rt2 rt7 rt8 rt15 rt16 arg1 arg0 arg2 m4 arg3 call6 a10 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsa_4 hsa_5 hgm_6 hcall_0 hp_10 hsa_11 hga_12 hgm_13 hcall_1 hp_17 hsa_18
  let rt3 := rt2
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_open_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt7 rt8 rt9 rt11 rt15 rt16 arg1 arg0 arg2 m4 .null arg3 call6 a10 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_select_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWriteErr (rt2) (rt5) (arg0) "untagged_responses" (mp1) (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 rt5 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_select_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_3)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_starttls_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "HAVE_SSL" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 k_5 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_starttls_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_12 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_uid_code k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "upper" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 k_12 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_uid_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_12 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_unselect_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_simple_command" (ev1)) →
    (ConcreteAttrWrite (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) (rt3) (arg0) "state" (.str "AUTH")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt3) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt3)).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 rt3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_IMAP4_unselect_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_Idler___next___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_imap" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ab.w17ab_Lib_imaplib_py_Idler___next___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt23 : Rt) (rt24 : Rt) (rt29 : Rt) (rt34 : Rt) (k_1 : Val) (arg0 : Val) (g5 : Val) (a8 : Val) (a10 : Val) (g11 : Val) (g13 : Val) (a16 : Val) (g17 : Val) (a20 : Val) (callkw22 : Val) (a26 : Val) (a28 : Val) (a31 : Val) (a33 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_imaplib_py_IMAP4_stream_open_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "host" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "port" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "sock" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_imaplib_file" (.none)) →
    (ConcreteGlobalRead (rt4) f "subprocess" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "Popen" (a8)) →
    (ConcreteAttrRead2 (rt4) (arg0) "command" (a10)) →
    (ConcreteGlobalRead (rt4) f "DEFAULT_BUFFER_SIZE" (g11)) →
    (ConcreteGlobalRead (rt4) f "subprocess" (g13)) →
    (ConcreteAttrRead2 (rt4) (g13) "PIPE" (a16)) →
    (ConcreteGlobalRead (rt4) f "subprocess" (g17)) →
    (ConcreteAttrRead2 (rt4) (g17) "PIPE" (a20)) →
    (kwNames (k_1) (rt4) = .ok kw21 (rt4)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [a10, g11, a16, a20, .bool true, .bool true])) (kw21) (rt4) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "process" (callkw22)) →
    (ConcreteAttrRead2 (rt24) (arg0) "process" (a26)) →
    (ConcreteAttrRead2 (rt24) (a26) "stdin" (a28)) →
    (ConcreteAttrWrite (rt24) (rt29) (arg0) "writefile" (a28)) →
    (ConcreteAttrRead2 (rt29) (arg0) "process" (a31)) →
    (ConcreteAttrRead2 (rt29) (a31) "stdout" (a33)) →
    (ConcreteAttrWrite (rt29) (rt34) (arg0) "readfile" (a33)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt23 rt24 rt29 rt34 k_1 arg0 g5 a8 a10 g11 g13 a16 g17 a20 callkw22 a26 a28 a31 a33 kw21 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hsa_4 hlg_5 hga_6 hga_7 hlg_8 hlg_9 hga_10 hlg_11 hga_12 hp_13 hcall_0 hp_17 hsa_18 hga_19 hga_20 hsa_21 hga_22 hga_23 hsa_24
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt25 := rt24
  let rt27 := rt25
  let rt30 := rt29
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_imaplib_py_IMAP4_stream_open_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt6 rt7 rt9 rt12 rt14 rt15 rt18 rt19 rt23 rt24 rt25 rt27 rt29 rt30 rt32 rt34 k_1 arg0 g5 a8 a10 g11 g13 a16 g17 a20 callkw22 a26 a28 a31 a33 kw21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib___init___py_invalidate_caches_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib___init___py_invalidate_caches_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_FileFinder_invalidate_caches_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_path_mtime" (.int (-1))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt1 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_FileFinder_invalidate_caches_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt18 : Rt) (rt21 : Rt) (rt24 : Rt) (rt26 : Rt) (rt31 : Rt) (rt33 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (g13 : Val) (a16 : Val) (arg1 : Val) (call17 : Val) (sm19 : Val) (sself20 : Val) (sm22 : Val) (sself23 : Val) (call25 : Val) (m28 : Val) (call30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_FileLoader_get_data_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SourceLoader" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SourcelessFileLoader" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ExtensionFileLoader" (g7)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (ConcreteGlobalRead (rt10) f "_io" (g13)) →
    (ConcreteAttrRead2 (rt10) (g13) "FileIO" (a16)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [arg1, .str "r"])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 1) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtLookupSpecial ext (call17) (specialName 0) (rt21) (rt24) (some (sm22, sself23))) →
    (ConcreteExtCall2 ext (sm22) ((withSelf (sself23) [])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt26) (call25) "read" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [.none, .none, .none])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (call30) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt10 rt18 rt21 rt24 rt26 rt31 rt33 g1 arg0 g3 g5 g7 call9 g13 a16 arg1 call17 sm19 sself20 sm22 sself23 call25 m28 call30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hlg_11 hga_12 hcall_1 hp_16 hls_17 hls_18 hcall_2 hp_22 hp_23 hgm_24 hcall_3 hp_28 hcall_4 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_FileLoader_get_data_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt21 rt24 rt26 rt27 rt31 rt33 g1 arg0 g3 g5 g7 call9 g13 a16 arg1 call17 sm19 sself20 sm22 sself23 call25 m28 .null call30 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_PathFinder__path_hooks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_PathFinder__path_hooks_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_PathFinder_invalidate_caches_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "list" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_PathFinder_invalidate_caches_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_SourceFileLoader_path_stats_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_path_stat" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_SourceFileLoader_path_stats_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_SourceLoader_path_stats_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "path_mtime" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_SourceLoader_path_stats_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_SourcelessFileLoader_get_code_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_filename" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 k_2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_external_py_SourcelessFileLoader_get_code_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g9 : Val) (g11 : Val) (a14 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_py_BuiltinImporter_create_module_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "builtin_module_names" (a6)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) (a2) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_call_with_frames_removed" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_imp" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "create_builtin" (a14)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a14, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt16 k_2 arg0 a2 g3 a6 g9 g11 a14 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hga_3 hct_4 hlg_5 hlg_6 hga_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_py_BuiltinImporter_create_module_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt12 rt13 rt16 k_2 arg0 a2 g3 a6 g9 g11 a14 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_py__DummyModuleLock___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "name" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "count" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt1 rt2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib__bootstrap_py__DummyModuleLock___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt10 : Rt) (rt25 : Rt) (rt29 : Rt) (k_2 : Val) (mod1 : Val) (m4 : Val) (g6 : Val) (callkw9 : Val) (arg0 : Val) (a12 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (g19 : Val) (m22 : Val) (arg1 : Val) (call24 : Val) (res26 : Val) (call28 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_abc_py_SourceLoader_path_mtime_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "warn" (m4)) →
    (ConcreteGlobalRead (rt2) f "DeprecationWarning" (g6)) →
    (kwNames (k_2) (rt2) = .ok kw8 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "SourceLoader.path_mtime is deprecated in favour of SourceLoader.path_stats().", g6, Val.int 2])) (kw8) (rt2) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "path_stats" (a12)) →
    (ConcreteAttrRead2 (rt10) (a12) "__func__" (a14)) →
    (ConcreteGlobalRead (rt10) f "SourceLoader" (g15)) →
    (ConcreteAttrRead2 (rt10) (g15) "path_stats" (a18)) →
    (((((if pyIs (rt10) (a14) (a18) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead (rt10) f "int" (g19)) →
    (ConcreteMethodRead (rt10) (arg0) "path_stats" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [arg1])) ([]) (rt10) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteBinOp2 (rt25) 26 (call24) (.str "mtime") (res26)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [res26])) ([]) (rt25) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt2 rt10 rt25 rt29 k_2 mod1 m4 g6 callkw9 arg0 a12 a14 g15 a18 g19 m22 arg1 call24 res26 call28 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hgm_4 hlg_5 hp_6 hcall_0 hp_10 hga_11 hga_12 hlg_13 hga_14 hp_15 hlg_16 hgm_17 hcall_1 hp_21 hbo_22 hcall_2 hp_26
  let rt3 := rt2
  let rt7 := rt3
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt17 := rt16
  let rt20 := rt17
  let rt21 := rt20
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_abc_py_SourceLoader_path_mtime_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt11 rt13 rt16 rt17 rt20 rt21 rt25 rt27 rt29 k_2 mod1 m4 .null g6 callkw9 arg0 a12 a14 g15 a18 g19 m22 .null arg1 call24 res26 call28 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_abc_py_SourceLoader_path_stats_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "path_mtime" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_abc_py_SourceLoader_path_stats_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_FileHash___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "partition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_FileHash___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_PathDistribution__name_from_stem_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_PathDistribution__name_from_stem_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt17 : Rt) (rt20 : Rt) (rt22 : Rt) (rt29 : Rt) (rt35 : Rt) (rt37 : Rt) (k_1 : Val) (g1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (sm15 : Val) (sself16 : Val) (sm18 : Val) (sself19 : Val) (call21 : Val) (arg0 : Val) (a24 : Val) (m26 : Val) (arg1 : Val) (call28 : Val) (m31 : Val) (callkw34 : Val) (call36 : Val) (kw33 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_PathDistribution_read_text_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "suppress" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "FileNotFoundError" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IsADirectoryError" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "KeyError" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "NotADirectoryError" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PermissionError" (g11)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3, g5, g7, g9, g11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call13) (specialName 1) (rt14) (rt17) (some (sm15, sself16))) →
    (ConcreteExtLookupSpecial ext (call13) (specialName 0) (rt17) (rt20) (some (sm18, sself19))) →
    (ConcreteExtCall2 ext (sm18) ((withSelf (sself19) [])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrRead2 (rt22) (arg0) "_path" (a24)) →
    (ConcreteMethodRead (rt22) (a24) "joinpath" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [arg1])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (call28) "read_text" (m31)) →
    (kwNames (k_1) (rt29) = .ok kw33 (rt29)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [.str "utf-8"])) (kw33) (rt29) (rt35) (callkw34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm15) ((withSelf (sself16) [.none, .none, .none])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (callkw34) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt14 rt17 rt20 rt22 rt29 rt35 rt37 k_1 g1 g3 g5 g7 g9 g11 call13 sm15 sself16 sm18 sself19 call21 arg0 a24 m26 arg1 call28 m31 callkw34 call36 kw33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hcall_0 hp_11 hls_12 hls_13 hcall_1 hp_17 hga_18 hgm_19 hcall_2 hp_23 hgm_24 hp_25 hcall_3 hp_29 hcall_4 hp_33
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt23 := rt22
  let rt25 := rt23
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_PathDistribution_read_text_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt17 rt20 rt22 rt23 rt25 rt29 rt30 rt35 rt37 k_1 g1 g3 g5 g7 g9 g11 call13 sm15 sself16 sm18 sself19 call21 arg0 a24 m26 .null arg1 call28 m31 .null callkw34 call36 kw33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_12) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_Prepared___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "name" (arg1)) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hp_3
  have hw := (PyLean.Bytecode.Wave17ac.w17ac_Lib_importlib_metadata___init___py_Prepared___init___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) hp_3

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard85_bridge_count : Nat := 75
def shard85_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard85_bridge_thm : shard85_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-85"
    pyFile := "Lib/configparser.py"
    pyFns := ["libBridgesExt_shard_85"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (35 ok, 40 err; 46 pure, 29 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt85.lean"
    status := .proven
    prop := ``shard85_bridge_spec
    thm := some ``shard85_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt85
