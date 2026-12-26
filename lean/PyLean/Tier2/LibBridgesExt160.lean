import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22ae
import PyLean.Bytecode.Wave22af
import PyLean.Bytecode.Wave22ag

/-!
PyLean.Tier2.LibBridgesExt160 — Auto-generated ConcreteBridgeExt2 Shards (Shard 160, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt160

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (call8 : Val) (a11 : Val) (a15 : Val) (a17 : Val) (a21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_NamespacePath__recalculate_L1107_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_get_parent_path" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "_last_parent_path" (a11)) →
    (ConcreteCompare 119 (call8) (a11) (.bool false)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_epoch" (a15)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_last_epoch" (a17)) →
    (ConcreteCompare 119 (a15) (a17) (.bool false)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_path" (a21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (a21) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt7 rt9 g1 arg0 m4 call6 call8 a11 a15 a17 a21 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hcall_1 hp_10 hp_11 hga_12 hcm_13 hga_14 hga_15 hcm_16 hga_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_NamespacePath__recalculate_L1107_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt12 rt14 rt16 rt18 rt20 g1 arg0 m4 .null call6 call8 a11 a15 a17 a21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (g3 : Val) (a6 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_PathFinder__path_importer_cache_L1216_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "path_importer_cache" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a6) (arg1) (res7)) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (res7) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt arg1 g3 a6 res7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hlg_2 hga_3 hbo_4 hp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_external_py_PathFinder__path_importer_cache_L1216_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 arg1 g3 a6 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) hp_5

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_py__DummyModuleLock_release_L404_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "count" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "count" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 23 (a6) (Val.int 1) (res7)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "count" (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt9 arg0 a2 a6 res7 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3 hbo_4 hsa_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_py__DummyModuleLock_release_L404_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt8 rt9 arg0 a2 a6 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt14 : Rt) (rt17 : Rt) (rt19 : Rt) (rt24 : Rt) (rt27 : Rt) (rt29 : Rt) (rt34 : Rt) (rt41 : Rt) (rt43 : Rt) (rt45 : Rt) (g1 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (arg0 : Val) (call10 : Val) (sm12 : Val) (sself13 : Val) (sm15 : Val) (sself16 : Val) (call18 : Val) (a21 : Val) (sm22 : Val) (sself23 : Val) (sm25 : Val) (sself26 : Val) (call28 : Val) (a31 : Val) (a36 : Val) (m38 : Val) (call40 : Val) (call42 : Val) (call44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_py__ModuleLock_acquire_L304_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_thread" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get_ident" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_BlockingOnManager" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [call6, arg0])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call10) (specialName 1) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtLookupSpecial ext (call10) (specialName 0) (rt14) (rt17) (some (sm15, sself16))) →
    (ConcreteExtCall2 ext (sm15) ((withSelf (sself16) [])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrRead2 (rt19) (arg0) "lock" (a21)) →
    (ConcreteExtLookupSpecial ext (a21) (specialName 1) (rt19) (rt24) (some (sm22, sself23))) →
    (ConcreteExtLookupSpecial ext (a21) (specialName 0) (rt24) (rt27) (some (sm25, sself26))) →
    (ConcreteExtCall2 ext (sm25) ((withSelf (sself26) [])) ([]) (rt27) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteAttrRead2 (rt29) (arg0) "count" (a31)) →
    (ConcreteCompare 88 (a31) (.ref (rt29).heap.size) (.bool true)) →
    (ConcreteAttrWrite ({ rt29 with heap := (rt29).heap.push (.list ([] : List Val).toArray) }) (rt34) (arg0) "owner" (call6)) →
    (ConcreteAttrRead2 (rt34) (arg0) "count" (a36)) →
    (ConcreteMethodRead (rt34) (a36) "append" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [.bool true])) ([]) (rt34) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm22) ((withSelf (sself23) [.none, .none, .none])) ([]) (rt41) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [.none, .none, .none])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.bool true) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt7 rt11 rt14 rt17 rt19 rt24 rt27 rt29 rt34 rt41 rt43 rt45 g1 m4 call6 g8 arg0 call10 sm12 sself13 sm15 sself16 call18 a21 sm22 sself23 sm25 sself26 call28 a31 a36 m38 call40 call42 call44 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hls_13 hls_14 hcall_2 hp_18 hga_19 hls_20 hls_21 hcall_3 hp_25 hga_26 hcm_27 hsa_28 hga_29 hgm_30 hcall_4 hp_34 hcall_5 hp_38 hcall_6 hp_42
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt20 := rt19
  let rt30 := rt29
  let rt32 := { rt30 with heap := (rt30).heap.push (.list ([] : List Val).toArray) }
  let rt35 := rt34
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_py__ModuleLock_acquire_L304_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt14 rt17 rt19 rt20 rt24 rt27 rt29 rt30 rt32 rt34 rt35 rt37 rt41 rt43 rt45 g1 m4 .null call6 g8 arg0 call10 sm12 sself13 sm15 sself16 call18 a21 sm22 sself23 sm25 sself26 call28 a31 a36 m38 .null call40 call42 call44
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_13) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_20) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_42

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_3 : Val) (g1 : Val) (a4 : Val) (a6 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_py__verbose_message_L494_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "flags" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "verbose" (a6)) →
    (ConcreteCompare 188 (a6) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt k_2 k_3 g1 a4 a6 arg1 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hcm_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib__bootstrap_py__verbose_message_L494_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 k_2 k_3 g1 a4 a6 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt12 : Rt) (k_3 : Val) (mod1 : Val) (arg0 : Val) (m6 : Val) (g8 : Val) (callkw11 : Val) (g13 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_machinery_py___getattr___L35_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (arg0) (.str "DEBUG_BYTECODE_SUFFIXES") (.bool true)) →
    (ConcreteMethodRead (rt2) (mod1) "warn" (m6)) →
    (ConcreteGlobalRead (rt2) f "DeprecationWarning" (g8)) →
    (kwNames (k_3) (rt2) = .ok kw10 (rt2)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "importlib.machinery.DEBUG_BYTECODE_SUFFIXES is deprecated; use importlib.machinery.BYTECODE_SUFFIXES instead.", g8, Val.int 2])) (kw10) (rt2) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "_DEBUG_BYTECODE_SUFFIXES" (g13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (g13) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt2 rt12 k_3 mod1 arg0 m6 g8 callkw11 g13 kw10 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hcm_3 hgm_4 hlg_5 hp_6 hcall_0 hp_10 hlg_11
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_machinery_py___getattr___L35_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt12 rt14 k_3 mod1 arg0 m6 .null g8 callkw11 g13 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt13 : Rt) (rt15 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (m6 : Val) (g8 : Val) (a11 : Val) (arg0 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Distribution__assemble_message_L546_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "_adapters" (rt2) (rt4) (impv3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (impv3) "Message" (m6)) →
    (ConcreteGlobalRead (rt4) f "email" (g8)) →
    (ConcreteAttrRead2 (rt4) (g8) "message_from_string" (a11)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [arg0])) ([]) (rt4) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt2 rt4 rt13 rt15 k_1 mod1 impv3 m6 g8 a11 arg0 call12 call14 h0 hc hip hst hown hrec hexc hp_0 him_1 hlz_2 hif_3 hp_4 hgm_5 hlg_6 hga_7 hcall_0 hp_11 hcall_1 hp_15
  let rt5 := rt4
  let rt9 := rt5
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Distribution__assemble_message_L546_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt13 rt15 k_1 mod1 impv3 m6 .null g8 a11 arg0 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_2) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt11 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt20 : Rt) (rt22 : Rt) (rt27 : Rt) (rt31 : Rt) (rt33 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (arg3 : Val) (fn3 : Val) (g8 : Val) (fn10 : Val) (call13 : Val) (g15 : Val) (fn17 : Val) (call19 : Val) (dv21 : Val) (m24 : Val) (call26 : Val) (call30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Distribution_files_L584_code k_1 k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg3)) } = rt2) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    ((setFuncAttrBody 1 (k_4) (fn3) : RM Unit) (rt5) = .ok () rt6) →
    (cellSet (Val.ref (rt1).heap.size) (fn3) (rt6) = .ok () rt7) →
    (ConcreteGlobalRead (rt7) f "pass_none" (g8)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt7 with heap := (rt7).heap.push (.tuple ([Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn10 rt11) →
    ((setFuncAttrBody 8 (.ref (rt7).heap.size) (fn10) : RM Unit) (rt11) = .ok () rt12) →
    (ConcreteExtCall2 ext (g8) ((withSelf (fn10) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "pass_none" (g15)) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt14) = .ok fn17 rt18) →
    (ConcreteExtCall2 ext (g15) ((withSelf (fn17) [])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt20) = .ok dv21 rt22) →
    ((dv21 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt22) (dv21) "_read_files_distinfo" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) true) →
    (ConcreteExtCall2 ext (call13) ((withSelf (.null) [call26])) ([]) (rt27) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteExtCall2 ext (call19) ((withSelf (.null) [call30])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (call32) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt1 rt2 rt4 rt5 rt6 rt7 rt11 rt12 rt14 rt18 rt20 rt22 rt27 rt31 rt33 k_1 k_2 k_3 k_4 arg0 arg3 fn3 g8 fn10 call13 g15 fn17 call19 dv21 m24 call26 call30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hp_11 hp_12 hcall_0 hp_16 hp_17 hlg_18 hp_19 hcall_1 hp_23 hp_24 hp_25 hp_26 hgm_27 hcall_2 hp_31 htr_32 hcall_3 hp_36 hcall_4 hp_40
  let rt9 := rt7
  let rt16 := rt14
  let rt23 := rt22
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Distribution_files_L584_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt6 rt7 rt9 rt11 rt12 rt14 rt16 rt18 rt20 rt22 rt23 rt27 rt29 rt31 rt33 k_1 k_2 k_3 k_4 arg0 arg3 fn3 g8 fn10 call13 g15 fn17 call19 dv21 m24 .null call26 call30 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 hp_24 hp_25 hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_36 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_EntryPoint__match_L240_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "pattern" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_EntryPoint__match_L240_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_FastPath___new___L836_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__new__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_FastPath___new___L836_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt22 : Rt) (rt26 : Rt) (g1 : Val) (g3 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (arg0 : Val) (a20 : Val) (call21 : Val) (a24 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_FastPath_mtime_L866_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "suppress" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "OSError" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "os" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "stat" (a18)) →
    (ConcreteAttrRead2 (rt14) (arg0) "root" (a20)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [a20])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrRead2 (rt22) (call21) "st_mtime" (a24)) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (a24) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt22 rt26 g1 g3 call5 sm7 sself8 sm10 sself11 call13 g15 a18 arg0 a20 call21 a24 call25 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hlg_13 hga_14 hga_15 hcall_2 hp_19 hga_20 hcall_3 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_FastPath_mtime_L866_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt9 rt12 rt14 rt16 rt17 rt19 rt22 rt23 rt26 g1 g3 call5 sm7 sself8 sm10 sself11 call13 g15 a18 arg0 a20 call21 a24 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt9 : Rt) (rt16 : Rt) (rt19 : Rt) (rt26 : Rt) (rt28 : Rt) (rt30 : Rt) (k_1 : Val) (mod1 : Val) (m4 : Val) (arg0 : Val) (a7 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (call15 : Val) (a18 : Val) (g20 : Val) (m23 : Val) (fn25 : Val) (call27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_FastPath_zip_children_L852_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "zipfile" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "Path" (m4)) →
    (ConcreteAttrRead2 (rt2) (arg0) "root" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a7])) ([]) (rt2) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (call8) "root" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "namelist" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt16) (call8) "joinpath" (a18)) →
    (ConcreteAttrWrite (rt16) (rt19) (arg0) "joinpath" (a18)) →
    (ConcreteGlobalRead (rt19) f "dict" (g20)) →
    (ConcreteMethodRead (rt19) (g20) "fromkeys" (m23)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt19) = .ok fn25 rt26) →
    (ConcreteExtCall2 ext (fn25) ((withSelf (call15) [])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [call27])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt2 rt9 rt16 rt19 rt26 rt28 rt30 k_1 mod1 m4 arg0 a7 call8 a11 m13 call15 a18 g20 m23 fn25 call27 call29 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hgm_3 hga_4 hcall_0 hp_8 hp_9 hga_10 hgm_11 hcall_1 hp_15 hp_16 hga_17 hsa_18 hlg_19 hgm_20 hp_21 hcall_2 hp_25 hcall_3 hp_29
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt9
  let rt12 := rt10
  let rt17 := rt16
  let rt21 := rt19
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_FastPath_zip_children_L852_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt10 rt12 rt16 rt17 rt19 rt21 rt22 rt26 rt28 rt30 k_1 mod1 m4 .null arg0 a7 call8 a11 m13 .null call15 a18 g20 m23 .null fn25 call27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) hp_21 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Lookup___init___L881_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 k_5 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Lookup___init___L881_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt22 : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (res7 : Val) (a12 : Val) (a14 : Val) (res15 : Val) (g17 : Val) (a20 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Lookup_search_L910_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "infos" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "normalized" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (a6) (res7)) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "eggs" (a12)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "legacy_normalized" (a14)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a12) (a14) (res15)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "itertools" (g17)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g17) "chain" (a20)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [res7, res15])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt22 arg1 arg0 a4 a6 res7 a12 a14 res15 g17 a20 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hga_3 hga_4 hbo_5 hp_6 htr_7 hga_8 hga_9 hbo_10 hp_11 hlg_12 hga_13 hcall_0 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt13
  let rt18 := rt16
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py_Lookup_search_L910_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 rt11 rt13 rt16 rt18 rt19 rt22 arg1 arg0 a4 a6 res7 a12 a14 res15 g17 a20 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py__topmost_L1168_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "parts" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata___init___py__topmost_L1168_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message___iter___L87_code)) →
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
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__iter__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message___iter___L87_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (rt23 : Rt) (rt25 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (m18 : Val) (g20 : Val) (arg1 : Val) (call22 : Val) (call24 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message___new___L78_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__new__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "vars" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call11])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteMethodRead (rt16) (call15) "update" (m18)) →
    (ConcreteGlobalRead (rt16) f "vars" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [arg1])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call11) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt6 rt8 rt12 rt16 rt23 rt25 cf2 g3 dv5 arg0 sup7 sa9 call11 g13 call15 m18 g20 arg1 call22 call24 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13 hp_14 hlg_15 hcall_2 hp_19 hgm_20 hlg_21 hcall_3 hp_25 hcall_4 hp_29
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt14 := rt12
  let rt17 := rt16
  let rt21 := rt17
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message___new___L78_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt21 rt23 rt25 cf2 g3 dv5 arg0 sup7 sa9 call11 g13 call15 m18 .null g20 arg1 call22 call24 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_0 : Val) (fn1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message__repair_headers_L105_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt4) f "vars" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 rt4 k_0 fn1 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message__repair_headers_L105_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_0 fn1 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt14 : Rt) (rt17 : Rt) (k_0 : Val) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (g11 : Val) (call13 : Val) (callkw16 : Val) (kw15 : List String) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message_as_string_L119_code k_0)) →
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
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "as_string" (sa9)) →
    (ConcreteGlobalRead (rt8) f "RawPolicy" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (kwNames (k_0) (rt14) = .ok kw15 (rt14)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [call13])) (kw15) (rt14) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (callkw16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt6 rt8 rt14 rt17 k_0 cf2 g3 dv5 arg0 sup7 sa9 g11 call13 callkw16 kw15 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hlg_9 hcall_1 hp_13 hp_14 hcall_2 hp_18
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22ae.w22ae_Lib_importlib_metadata__adapters_py_Message_as_string_L119_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt17 k_0 cf2 g3 dv5 arg0 sup7 sa9 g11 call13 callkw16 kw15 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt16 : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (g4 : Val) (a7 : Val) (dv8 : Val) (call10 : Val) (fn12 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_metadata__context_py_ExceptionTrap_raises_L72_code k_1)) →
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
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg2)) } = rt3) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "functools" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "wraps" (a7)) →
    (cellGet (Val.ref (rt1).heap.size) (rt3) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (a7) ((withSelf (.null) [dv8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt11 with heap := (rt11).heap.push (.tuple ([Val.ref (rt2).heap.size, Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn12 rt13) →
    ((setFuncAttrBody 8 (.ref (rt11).heap.size) (fn12) : RM Unit) (rt13) = .ok () rt14) →
    (ConcreteExtCall2 ext (call10) ((withSelf (fn12) [])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 rt11 rt13 rt14 rt16 k_1 arg0 arg1 arg2 g4 a7 dv8 call10 fn12 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 hga_10 hp_11 hp_12 hcall_0 hp_16 hp_17 hp_18 hcall_1 hp_22 hp_23
  let rt5 := rt3
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_metadata__context_py_ExceptionTrap_raises_L72_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt11 rt13 rt14 rt16 k_1 arg0 arg1 arg2 g4 a7 dv8 call10 fn12 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 hp_18 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt7 : Rt) (rt9 : Rt) (rt10 : Rt) (rt12 : Rt) (rt13 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (arg1 : Val) (dv3 : Val) (fn8 : Val) (fn11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_metadata__functools_py_method_cache_L8_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    (cellGet (Val.ref (rt1).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteTruthy (rt4) (dv3) true) →
    (cellSet (Val.ref (rt1).heap.size) (dv3) (rt4) = .ok () rt7) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt7 with heap := (rt7).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn8 rt9) →
    ((setFuncAttrBody 8 (.ref (rt7).heap.size) (fn8) : RM Unit) (rt9) = .ok () rt10) →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) (rt10) = .ok fn11 rt12) →
    (ConcreteAttrWrite (rt12) (rt13) (fn8) "cache_clear" (fn11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 22) f none rt = .ok (fn8) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt1 rt2 rt4 rt7 rt9 rt10 rt12 rt13 k_1 k_2 arg0 arg1 dv3 fn8 fn11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 htr_8 hp_9 hp_10 hp_11 hp_12 hp_13 hsa_14
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_metadata__functools_py_method_cache_L8_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt6 rt7 rt9 rt10 rt12 rt13 k_1 k_2 arg0 arg1 dv3 fn8 fn11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_8) hp_9 hp_10 hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_metadata__text_py_FoldedCase_lower_L91_code)) →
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
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "lower" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hp_6 hcall_0 hga_8 hcall_1 hp_12
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_metadata__text_py_FoldedCase_lower_L91_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath___init___L118_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (call3) (Val.int 1) (.bool false)) →
    (ConcreteAttrWrite (rt4) (rt7) (arg0) "_path" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt4 rt7 g1 arg1 call3 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcm_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py_CompatibilityFiles_OrphanPath___init___L118_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 g1 arg1 call3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt27 : Rt) (rt29 : Rt) (g1 : Val) (g3 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (arg0 : Val) (a16 : Val) (a18 : Val) (m20 : Val) (a23 : Val) (a25 : Val) (call26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py_CompatibilityFiles__reader_L145_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "suppress" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "AttributeError" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (arg0) "spec" (a16)) →
    (ConcreteAttrRead2 (rt14) (a16) "loader" (a18)) →
    (ConcreteMethodRead (rt14) (a18) "get_resource_reader" (m20)) →
    (ConcreteAttrRead2 (rt14) (arg0) "spec" (a23)) →
    (ConcreteAttrRead2 (rt14) (a23) "name" (a25)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [a25])) ([]) (rt14) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt27) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call26) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt27 rt29 g1 g3 call5 sm7 sself8 sm10 sself11 call13 arg0 a16 a18 m20 a23 a25 call26 call28 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hga_13 hga_14 hgm_15 hga_16 hga_17 hcall_2 hp_21 hcall_3 hp_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  let rt22 := rt19
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py_CompatibilityFiles__reader_L145_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt9 rt12 rt14 rt15 rt17 rt19 rt22 rt24 rt27 rt29 g1 g3 call5 sm7 sself8 sm10 sself11 call13 arg0 a16 a18 m20 .null a23 a25 call26 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py__io_wrapper_L32_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "r") (.bool false)) →
    (ConcreteCompare 88 (arg1) (.str "rb") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py__io_wrapper_L32_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py_wrap_spec_L163_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SpecLoaderAdapter" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__spec__" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "TraversableResourcesLoader" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, g5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt8 g1 arg0 a4 g5 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__adapters_py_wrap_spec_L163_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 g1 arg0 a4 g5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt12 : Rt) (rt13 : Rt) (rt19 : Rt) (rt21 : Rt) (rt27 : Rt) (rt31 : Rt) (k_1 : Val) (k_2 : Val) (arg4 : Val) (fn2 : Val) (fn5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g14 : Val) (a17 : Val) (dv18 : Val) (call20 : Val) (g22 : Val) (a25 : Val) (call26 : Val) (g28 : Val) (call30 : Val) (a33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__common_py__infer_caller_L56_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn2 rt3) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn2) : RM Unit) (rt3) = .ok () rt4) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) (rt4) = .ok fn5 rt6) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "inspect" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "stack" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call11) (rt12) = .ok () rt13) →
    (ConcreteGlobalRead (rt13) f "itertools" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "filterfalse" (a17)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt13) = .ok dv18 rt19) →
    ((dv18 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (a17) ((withSelf (.null) [fn2, dv18])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "itertools" (g22)) →
    (ConcreteAttrRead2 (rt21) (g22) "filterfalse" (a25)) →
    (ConcreteExtCall2 ext (a25) ((withSelf (.null) [fn5, call20])) ([]) (rt21) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "next" (g28)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [call26])) ([]) (rt27) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteAttrRead2 (rt31) (call30) "frame" (a33)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (a33) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt1 rt3 rt4 rt6 rt12 rt13 rt19 rt21 rt27 rt31 k_1 k_2 arg4 fn2 fn5 g7 a10 call11 g14 a17 dv18 call20 g22 a25 call26 g28 call30 a33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hga_9 hcall_0 hp_13 hp_14 hlg_15 hga_16 hp_17 hp_18 hcall_1 hp_22 hp_23 hlg_24 hga_25 hcall_2 hp_29 hp_30 hlg_31 hcall_3 hp_35 hga_36
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  let rt16 := rt15
  let rt23 := rt21
  let rt24 := rt23
  let rt29 := rt27
  let rt32 := rt31
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources__common_py__infer_caller_L56_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt16 rt19 rt21 rt23 rt24 rt27 rt29 rt31 rt32 k_1 k_2 arg4 fn2 fn5 g7 a10 call11 g14 a17 dv18 call20 g22 a25 call26 g28 call30 a33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 hp_18 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt12 : Rt) (rt14 : Rt) (k_0 : Val) (fn1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_abc_py_TraversableResources_contents_L188_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (ConcreteMethodRead (rt2) (arg0) "files" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (call6) "iterdir" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn1) ((withSelf (call11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt2 rt7 rt12 rt14 k_0 fn1 arg0 m4 call6 m9 call11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hcall_2 hp_15
  let rt3 := rt2
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_abc_py_TraversableResources_contents_L188_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt12 rt14 k_0 fn1 arg0 m4 .null call6 m9 .null call11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_15

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt18 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (sm6 : Val) (sself7 : Val) (sm9 : Val) (sself10 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_abc_py_Traversable_read_bytes_L86_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "open" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "rb"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 1) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 0) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt13) (call12) "read" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [.none, .none, .none])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call17) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt5 rt8 rt11 rt13 rt18 rt20 arg0 m2 call4 sm6 sself7 sm9 sself10 call12 m15 call17 call19 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hls_6 hls_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17 hcall_3 hp_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_abc_py_Traversable_read_bytes_L86_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt11 rt13 rt14 rt18 rt20 arg0 m2 .null call4 sm6 sself7 sm9 sself10 call12 m15 .null call17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_21

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt12 : Rt) (rt21 : Rt) (rt24 : Rt) (rt30 : Rt) (rt32 : Rt) (rt34 : Rt) (k_0 : Val) (k_2 : Val) (k_3 : Val) (fn1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (a16 : Val) (g17 : Val) (callkw20 : Val) (callkw23 : Val) (g25 : Val) (a28 : Val) (fn29 : Val) (call31 : Val) (call33 : Val) (kw19 : List String) (kw22 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_readers_py_MultiplexedPath_iterdir_L79_code k_0 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (ConcreteAttrRead2 (rt2) (arg0) "_paths" (a4)) →
    (ConcreteExtCall2 ext (fn1) ((withSelf (a4) [])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "operator" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "attrgetter" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [.str "name"])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "itertools" (g13)) →
    (ConcreteAttrRead2 (rt12) (g13) "groupby" (a16)) →
    (ConcreteGlobalRead (rt12) f "sorted" (g17)) →
    (kwNames (k_2) (rt12) = .ok kw19 (rt12)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [call5, call11])) (kw19) (rt12) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (kwNames (k_2) (rt21) = .ok kw22 (rt21)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [callkw20, call11])) (kw22) (rt21) (rt24) (callkw23)) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "map" (g25)) →
    (ConcreteAttrRead2 (rt24) (arg0) "_follow" (a28)) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) (rt24) = .ok fn29 rt30) →
    (ConcreteExtCall2 ext (fn29) ((withSelf (callkw23) [])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [a28, call31])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt2 rt6 rt12 rt21 rt24 rt30 rt32 rt34 k_0 k_2 k_3 fn1 arg0 a4 call5 g7 a10 call11 g13 a16 g17 callkw20 callkw23 g25 a28 fn29 call31 call33 kw19 kw22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13 hp_14 hlg_15 hga_16 hlg_17 hp_18 hcall_2 hp_22 hp_23 hcall_3 hp_27 hp_28 hlg_29 hga_30 hp_31 hcall_4 hp_35 hcall_5 hp_39
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  let rt26 := rt24
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_readers_py_MultiplexedPath_iterdir_L79_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt21 rt24 rt26 rt27 rt30 rt32 rt34 k_0 k_2 k_3 fn1 arg0 a4 call5 g7 a10 call11 g13 a16 g17 callkw20 callkw23 g25 a28 fn29 call31 call33 kw19 kw22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) hp_31 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_35 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_readers_py_ZipReader_open_resource_L45_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "open_resource" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_readers_py_ZipReader_open_resource_L45_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt12 : Rt) (rt18 : Rt) (rt25 : Rt) (rt27 : Rt) (rt33 : Rt) (k_0 : Val) (arg0 : Val) (fn2 : Val) (dv5 : Val) (a8 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (g15 : Val) (dv17 : Val) (a20 : Val) (m22 : Val) (call24 : Val) (call26 : Val) (g28 : Val) (a31 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_simple_py_ResourceContainer_iterdir_L64_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt1 with heap := (rt1).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn2 rt3) →
    ((setFuncAttrBody 8 (.ref (rt1).heap.size) (fn2) : RM Unit) (rt3) = .ok () rt4) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt6) (dv5) "reader" (a8)) →
    (ConcreteAttrRead2 (rt6) (a8) "resources" (a10)) →
    (ConcreteExtCall2 ext (fn2) ((withSelf (a10) [])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "map" (g13)) →
    (ConcreteGlobalRead (rt12) f "ResourceContainer" (g15)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt12) = .ok dv17 rt18) →
    ((dv17 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt18) (dv17) "reader" (a20)) →
    (ConcreteMethodRead (rt18) (a20) "children" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [g15, call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt27) f "itertools" (g28)) →
    (ConcreteAttrRead2 (rt27) (g28) "chain" (a31)) →
    (ConcreteExtCall2 ext (a31) ((withSelf (.null) [call11, call26])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call32) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt1 rt3 rt4 rt6 rt12 rt18 rt25 rt27 rt33 k_0 arg0 fn2 dv5 a8 a10 call11 g13 g15 dv17 a20 m22 call24 call26 g28 a31 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hga_7 hga_8 hcall_0 hp_12 hp_13 hlg_14 hlg_15 hp_16 hp_17 hga_18 hgm_19 hcall_1 hp_23 hcall_2 hp_27 hp_28 hlg_29 hga_30 hcall_3 hp_34
  let rt7 := rt6
  let rt9 := rt7
  let rt14 := rt12
  let rt16 := rt14
  let rt19 := rt18
  let rt21 := rt19
  let rt29 := rt27
  let rt30 := rt29
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_resources_simple_py_ResourceContainer_iterdir_L64_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt7 rt9 rt12 rt14 rt16 rt18 rt19 rt21 rt25 rt27 rt29 rt30 rt33 k_0 arg0 fn2 dv5 a8 a10 call11 g13 g15 dv17 a20 m22 .null call24 call26 g28 a31 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val) (dv3 : Val) (m6 : Val) (dv8 : Val) (call10 : Val) (fn12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_util_py_LazyLoader_factory_L244_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt4) (dv3) "_LazyLoader__check_eager_loader" (m6)) →
    (cellGet (Val.ref (rt1).heap.size) (rt4) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [dv8])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt11 with heap := (rt11).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn12 rt13) →
    ((setFuncAttrBody 8 (.ref (rt11).heap.size) (fn12) : RM Unit) (rt13) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (fn12) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt1 rt2 rt4 rt9 rt11 rt13 rt14 k_1 arg0 arg1 dv3 m6 dv8 call10 fn12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hgm_8 hp_9 hp_10 hcall_0 hp_14 hp_15 hp_16
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_util_py_LazyLoader_factory_L244_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt9 rt11 rt13 rt14 k_1 arg0 arg1 dv3 m6 .null dv8 call10 fn12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 hp_10 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 hp_16

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt17 : Rt) (rt19 : Rt) (rt26 : Rt) (rt30 : Rt) (rt34 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (a9 : Val) (res10 : Val) (sm12 : Val) (sself13 : Val) (sm15 : Val) (sself16 : Val) (call18 : Val) (g20 : Val) (m23 : Val) (call25 : Val) (g27 : Val) (call29 : Val) (g31 : Val) (arg1 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_util_py__LazyModule___getattribute___L171_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__getattribute__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, .str "__spec__"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (call6) "loader_state" (a9)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt7) 26 (a9) (.str "lock") (res10)) →
    (ConcreteExtLookupSpecial ext (res10) (specialName 1) (rt7) (rt14) (some (sm12, sself13))) →
    (ConcreteExtLookupSpecial ext (res10) (specialName 0) (rt14) (rt17) (some (sm15, sself16))) →
    (ConcreteExtCall2 ext (sm15) ((withSelf (sself16) [])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteGlobalRead (rt19) f "object" (g20)) →
    (ConcreteMethodRead (rt19) (g20) "__getattribute__" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg0, .str "__class__"])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteGlobalRead (rt26) f "_LazyModule" (g27)) →
    (((((if pyIs (rt26) (call25) (g27) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [.none, .none, .none])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteGlobalRead (rt30) f "getattr" (g31)) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [arg0, arg1])) ([]) (rt30) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt7 rt14 rt17 rt19 rt26 rt30 rt34 g1 m4 arg0 call6 a9 res10 sm12 sself13 sm15 sself16 call18 g20 m23 call25 g27 call29 g31 arg1 call33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hp_10 hbo_11 hls_12 hls_13 hcall_1 hp_17 hlg_18 hgm_19 hcall_2 hp_23 hlg_24 hp_25 hcall_3 hp_29 hlg_30 hcall_4 hp_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt21 := rt19
  let rt22 := rt21
  let rt28 := rt26
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_util_py__LazyModule___getattribute___L171_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt11 rt14 rt17 rt19 rt21 rt22 rt26 rt28 rt30 rt32 rt34 g1 m4 .null arg0 call6 a9 res10 sm12 sself13 sm15 sself16 call18 g20 m23 .null call25 g27 call29 g31 arg1 call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_12) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_3 : Val) (k_6 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g8 : Val) (a11 : Val) (g14 : Val) (a17 : Val) (res18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_util_py_find_spec_L69_code k_3 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "startswith" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "sys" (g8)) →
    (ConcreteAttrRead2 (rt5) (g8) "modules" (a11)) →
    (ConcreteContains (rt5) (a11) (arg0) true) →
    (ConcreteGlobalRead (rt5) f "sys" (g14)) →
    (ConcreteAttrRead2 (rt5) (g14) "modules" (a17)) →
    (ConcreteBinOp2 (rt5) 26 (a17) (arg0) (res18)) →
    (7 < f.fast.size) →
    ((res18 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt5 k_3 k_6 arg0 m2 call4 g8 a11 g14 a17 res18 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 htr_6 hp_7 hlg_8 hga_9 hct_10 hlg_11 hga_12 hbo_13 hp_14 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_importlib_util_py_find_spec_L69_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt15 rt16 rt19 k_3 k_6 arg0 m2 .null call4 g8 a11 g14 a17 res18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 hp_15

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt19 : Rt) (mp1 : Val) (ev4 : Val) (g6 : Val) (g11 : Val) (m14 : Val) (arg1 : Val) (g16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py__check_instance_L1710_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "object" (ev4)) →
    (ConcreteGlobalRead (setExcInfoVal (ev4) (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5))) f "AttributeError" (g6)) →
    (checkExceptTypeValid (g6) (setExcInfoVal (ev4) (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5))) = .ok () rt8) →
    (givenMatches (ev4) 8 (g6) (rt8) = .ok true rt10) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5)))) (rt10)) f "dict" (g11)) →
    (ConcreteMethodRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5)))) (rt10)) (g11) "get" (m14)) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5)))) (rt10)) f "_sentinel" (g16)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [mp1, arg1, g16])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5)))) (rt10)) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt2 rt5 rt8 rt10 rt19 mp1 ev4 g6 g11 m14 arg1 g16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hlge_4 hlg_5 hp_6 hp_7 hlg_8 hgm_9 hlg_10 hcall_0 hp_14
  let rt3 := rt2
  let rt7 := setExcInfoVal (ev4) (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5))
  let rt12 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev4) (rt5)))) (rt10)
  let rt13 := rt12
  let rt17 := rt13
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py__check_instance_L1710_wp) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt8 rt10 rt12 rt13 rt17 rt19 mp1 ev4 g6 g11 m14 .null arg1 g16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py__get_code_position_L1595_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (k_1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt k_1 arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py__get_code_position_L1595_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_1 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py__getmembers_L485_code k_0 k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 k_0 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py__getmembers_L485_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_classify_class_attrs_L548_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getmro" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_classify_class_attrs_L548_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_cleandoc_L821_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "expandtabs" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_cleandoc_L821_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt16 : Rt) (rt24 : Rt) (rt30 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g19 : Val) (a22 : Val) (call23 : Val) (g27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_findsource_L981_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getsourcefile" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteGlobalRead (rt4) f "linecache" (g7)) →
    (ConcreteAttrRead2 (rt4) (g7) "checkcache" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [call3])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGlobalRead (rt12) f "getmodule" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0, call3])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt16) (call15) false) →
    (ConcreteGlobalRead (rt16) f "linecache" (g19)) →
    (ConcreteAttrRead2 (rt16) (g19) "getlines" (a22)) →
    (ConcreteExtCall2 ext (a22) ((withSelf (.null) [call3])) ([]) (rt16) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt24) (call23) true) →
    (ConcreteGlobalRead (rt24) f "ismodule" (g27)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [arg0])) ([]) (rt24) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteTruthy (rt30) (call29) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 41) f none rt = .ok (.ref (rt30).heap.size) { { rt30 with heap := (rt30).heap.push (.tuple ([call23, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt30 with heap := (rt30).heap.push (.tuple ([call23, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt4 rt12 rt16 rt24 rt30 g1 arg0 call3 g7 a10 call11 g13 call15 g19 a22 call23 g27 call29 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7 hlg_8 hga_9 hcall_1 hp_13 hlg_14 hcall_2 hp_18 hp_19 htr_20 hlg_21 hga_22 hcall_3 hp_26 hp_27 htr_28 hlg_29 hcall_4 hp_33 htr_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt21 := rt20
  let rt26 := rt24
  let rt28 := rt26
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_findsource_L981_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt21 rt24 rt26 rt28 rt30 rt32 g1 arg0 call3 g7 a10 call11 g13 call15 g19 a22 call23 g27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt18 : Rt) (rt26 : Rt) (rt50 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a8 : Val) (a10 : Val) (a12 : Val) (g13 : Val) (sl15 : Val) (call17 : Val) (g19 : Val) (res21 : Val) (sl23 : Val) (call25 : Val) (res27 : Val) (a30 : Val) (g31 : Val) (res33 : Val) (a38 : Val) (g39 : Val) (res41 : Val) (g45 : Val) (res47 : Val) (call49 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getargs_L1235_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "iscode" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteAttrRead2 (rt4) (arg0) "co_varnames" (a8)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "co_argcount" (a10)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "co_kwonlyargcount" (a12)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "list" (g13)) →
    (ConcreteGetItem ({ rt4 with heap := (rt4).heap.push (.slice (.none) (a10) .none) }) (a8) (.ref (rt4).heap.size) (sl15)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [sl15])) ([]) ({ rt4 with heap := (rt4).heap.push (.slice (.none) (a10) .none) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "list" (g19)) →
    (ConcreteBinOp2 (rt18) 0 (a10) (a12) (res21)) →
    (ConcreteGetItem ({ rt18 with heap := (rt18).heap.push (.slice (a10) (res21) .none) }) (a8) (.ref (rt18).heap.size) (sl23)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [sl23])) ([]) ({ rt18 with heap := (rt18).heap.push (.slice (a10) (res21) .none) }) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt26) 13 (a10) (a12) (res27)) →
    (2 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt26) (arg0) "co_flags" (a30)) →
    (ConcreteGlobalRead (rt26) f "CO_VARARGS" (g31)) →
    (ConcreteBinOp2 (rt26) 1 (a30) (g31) (res33)) →
    (ConcreteTruthy (rt26) (res33) false) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt26) (arg0) "co_flags" (a38)) →
    (ConcreteGlobalRead (rt26) f "CO_VARKEYWORDS" (g39)) →
    (ConcreteBinOp2 (rt26) 1 (a38) (g39) (res41)) →
    (ConcreteTruthy (rt26) (res41) false) →
    (ConcreteGlobalRead (rt26) f "Arguments" (g45)) →
    (ConcreteBinOp2 (rt26) 0 (call17) (call25) (res47)) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [res47, .none, .none])) ([]) (rt26) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 55) f none rt = .ok (call49) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt4 rt18 rt26 rt50 g1 arg0 call3 a8 a10 a12 g13 sl15 call17 g19 res21 sl23 call25 res27 a30 g31 res33 a38 g39 res41 g45 res47 call49 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6 hga_7 hp_8 hga_9 hp_10 hga_11 hp_12 hlg_13 hgi_14 hcall_1 hp_18 hp_19 hlg_20 hbo_21 hgi_22 hcall_2 hp_26 hp_27 hbo_28 hp_29 hp_30 hga_31 hlg_32 hbo_33 htr_34 hp_35 hga_36 hlg_37 hbo_38 htr_39 hlg_40 hbo_41 hcall_3 hp_45
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  let rt16 := { rt14 with heap := (rt14).heap.push (.slice (.none) (a10) .none) }
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := { rt22 with heap := (rt22).heap.push (.slice (a10) (res21) .none) }
  let rt28 := rt26
  let rt29 := rt28
  let rt32 := rt29
  let rt34 := rt32
  let rt36 := rt34
  let rt37 := rt36
  let rt40 := rt37
  let rt42 := rt40
  let rt44 := rt42
  let rt46 := rt44
  let rt48 := rt46
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getargs_L1235_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt34 rt36 rt37 rt40 rt42 rt44 rt46 rt48 rt50 g1 arg0 call3 a8 a10 a12 g13 sl15 call17 g19 res21 sl23 call25 res27 a30 g31 res33 a38 g39 res41 g45 res47 call49
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34) hp_35 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_38) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_45

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt18 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (g15 : Val) (arg1 : Val) (call17 : Val) (g19 : Val) (g21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getattr_static_L1759_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_sentinel" (g1)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "type" (g7)) →
    (ConcreteGlobalRead (rt6) f "_static_getmro" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [call5])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteContains (rt12) (call11) (g7) true) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "_check_class" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg0, arg1])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "_sentinel" (g19)) →
    (((((if pyIs (rt18) (g1) (g19) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteGlobalRead (rt18) f "_sentinel" (g21)) →
    (((((if pyIs (rt18) (g1) (g21) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (g1) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt6 rt12 rt18 g1 g3 arg0 call5 g7 g9 call11 g15 arg1 call17 g19 g21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hlg_10 hlg_11 hcall_1 hp_15 hct_16 hp_17 hlg_18 hcall_2 hp_22 hp_23 hlg_24 hp_25 hlg_26 hp_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getattr_static_L1759_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 g1 g3 arg0 call5 g7 g9 call11 g15 arg1 call17 g19 g21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_16) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) hp_27

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getblock_L1146_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "BlockFinder" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getblock_L1146_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getcallargs_L1458_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getfullargspec" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getcallargs_L1458_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getclosurevars_L1520_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "ismethod" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getclosurevars_L1520_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getframeinfo_L1602_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "istraceback" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_1 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getframeinfo_L1602_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_1 : Val) (k_4 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getfullargspec_L1265_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_signature_from_callable" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "Exception" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 rt5 rt7 k_1 k_4 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getfullargspec_L1265_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_1 k_4 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (arg1 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getmembers_L527_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_getmembers" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt6 g1 arg0 arg1 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getmembers_L527_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 g1 arg0 arg1 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (arg1 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getmembers_static_L532_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_getmembers" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr_static" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt6 g1 arg0 arg1 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getmembers_static_L532_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 g1 arg0 arg1 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getmodulename_L877_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getmodulename_L877_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg3 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getsourcefile_L889_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "getfile" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt1 rt3 k_1 k_2 k_3 arg3 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getsourcefile_L889_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 k_2 k_3 arg3 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getsourcelines_L1165_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "unwrap" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22af.w22af_Lib_inspect_py_getsourcelines_L1165_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_BoundArguments_apply_defaults_L2913_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "arguments" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_BoundArguments_apply_defaults_L2913_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_BoundArguments_kwargs_L2884_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteAttrErr (rt2) (rt5) (arg0) "_signature" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 7 } (ev4) (rt5))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 rt5 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hp_4 hgae_5
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_BoundArguments_kwargs_L2884_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_5)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (rt8 : Rt) (rt9 : Rt) (rt17 : Rt) (rt29 : Rt) (rt38 : Rt) (rt41 : Rt) (k_6 : Val) (g1 : Val) (arg2 : Val) (call3 : Val) (arg0 : Val) (arg3 : Val) (g6 : Val) (arg4 : Val) (arg1 : Val) (g10 : Val) (g12 : Val) (g14 : Val) (call16 : Val) (res20 : Val) (g26 : Val) (call28 : Val) (m35 : Val) (call37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Parameter___init___L2697_code k_6)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ParameterKind" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_kind" (call3)) →
    (ConcreteGlobalRead (rt5) f "_empty" (g6)) →
    (((((if pyIs (rt5) (arg3) (g6) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteAttrWrite (rt5) (rt8) (arg0) "_default" (arg3)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_annotation" (arg4)) →
    (ConcreteGlobalRead (rt9) f "_empty" (g10)) →
    (((((if pyIs (rt9) (arg1) (g10) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead (rt9) f "isinstance" (g12)) →
    (ConcreteGlobalRead (rt9) f "str" (g14)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg1, g14])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) true) →
    (ConcreteBinOp2 (rt17) 26 (arg1) (Val.int 0) (res20)) →
    (ConcreteCompare 88 (res20) (.str ".") (.bool false)) →
    (ConcreteCompare 88 (arg1) (.str ".format") (.bool false)) →
    (ConcreteGlobalRead (rt17) f "iskeyword" (g26)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [arg1])) ([]) (rt17) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteTruthy (rt29) (call28) false) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt29) (call28) false) →
    (ConcreteMethodRead (rt29) (arg1) "isidentifier" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [])) ([]) (rt29) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteTruthy (rt38) (call37) true) →
    (ConcreteAttrWrite (rt38) (rt41) (arg0) "_name" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 55) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt4 rt5 rt8 rt9 rt17 rt29 rt38 rt41 k_6 g1 arg2 call3 arg0 arg3 g6 arg4 arg1 g10 g12 g14 call16 res20 g26 call28 m35 call37 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hsa_10 hlg_11 hp_12 hsa_13 hsa_14 hlg_15 hp_16 hlg_17 hlg_18 hcall_1 hp_22 htr_23 hbo_24 hcm_25 hcm_26 hlg_27 hcall_2 hp_31 htr_32 hp_33 htr_34 hgm_35 hcall_3 hp_39 htr_40 hsa_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  let rt21 := rt19
  let rt22 := rt21
  let rt24 := rt22
  let rt27 := rt24
  let rt31 := rt29
  let rt33 := rt31
  let rt34 := rt33
  let rt40 := rt38
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Parameter___init___L2697_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt22 rt24 rt27 rt29 rt31 rt33 rt34 rt38 rt40 rt41 k_6 g1 arg2 call3 arg0 arg3 g6 arg4 arg1 g10 g12 g14 call16 res20 g26 call28 m35 .null call37
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) hp_33 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_39 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_40) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_0 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (g11 : Val) (g13 : Val) (res17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Parameter__format_L2791_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "kind" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a4)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_annotation" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_empty" (g7)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) (g7) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_default" (a10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_empty" (g11)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) (g11) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_VAR_POSITIONAL" (g13)) →
    (ConcreteCompare 88 (a2) (g13) (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "*") (a4) (res17)) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 28) f none rt = .ok (res17) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt k_0 arg0 a2 a4 a6 g7 a10 g11 g13 res17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hga_5 hlg_6 hp_7 hga_8 hlg_9 hp_10 hlg_11 hcm_12 hbo_13 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Parameter__format_L2791_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt8 rt9 rt12 rt14 rt15 rt18 k_0 arg0 a2 a4 a6 g7 a10 g11 g13 res17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_13) hp_14

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature___hash___L3097_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_hash_basis" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature___hash___L3097_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (k_6 : Val) (arg1 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature___init___L2993_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "OrderedDict" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "types" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "MappingProxyType" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [call3])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_parameters" (call9)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_return_annotation" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt4 rt10 rt11 rt12 k_6 arg1 g1 call3 g5 a8 call9 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hlg_10 hga_11 hcall_1 hp_15 hsa_16 hsa_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature___init___L2993_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt11 rt12 k_6 arg1 g1 call3 g5 a8 call9 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_3 : Val) (k_7 : Val) (k_11 : Val) (k_13 : Val) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature__bind_L3109_code k_3 k_7 k_11 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "iter" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 rt5 k_3 k_7 k_11 k_13 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlge_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature__bind_L3109_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_3 k_7 k_11 k_13 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature__hash_basis_L3088_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "tuple" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 k_0 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature__hash_basis_L3088_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature_format_L3279_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "parameters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py_Signature_format_L3279_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__get_details_for_cli_L3370_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getmodule" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__get_details_for_cli_L3370_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_5 : Val) (k_10 : Val) (k_13 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__main_L3459_code k_2 k_5 k_10 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "argparse" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt2 k_2 k_5 k_10 k_13 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__main_L3459_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_2 k_5 k_10 k_13 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt15 : Rt) (rt19 : Rt) (rt23 : Rt) (rt28 : Rt) (rt35 : Rt) (rt42 : Rt) (rt47 : Rt) (rt52 : Rt) (arg0 : Val) (res1 : Val) (m4 : Val) (call6 : Val) (fmt10 : Val) (res12 : Val) (fmt14 : Val) (res16 : Val) (fmt18 : Val) (res20 : Val) (fmt22 : Val) (m25 : Val) (call27 : Val) (m32 : Val) (call34 : Val) (m39 : Val) (call41 : Val) (m44 : Val) (call46 : Val) (m49 : Val) (call51 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__render_details_for_cli_L3428_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (.str "target") (res1)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "alias"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt7) (call6) false) →
    (3 < f.fast.size) →
    (∀ sv, (res1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res1) (.null) (rt7) (rt11) (fmt10)) →
    (ConcreteBinOp2 (rt11) 26 (arg0) (.str "origin") (res12)) →
    (∀ sv, (res12 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res12) (.null) (rt11) (rt15) (fmt14)) →
    (ConcreteBinOp2 (rt15) 26 (arg0) (.str "source") (res16)) →
    (∀ sv, (res16 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res16) (.null) (rt15) (rt19) (fmt18)) →
    (ConcreteBinOp2 (rt19) 26 (arg0) (.str "cached") (res20)) →
    (∀ sv, (res20 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res20) (.null) (rt19) (rt23) (fmt22)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead ({ rt23 with heap := (rt23).heap.push (.list ([.str (String.join (([Val.str "Target: ", fmt10] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Origin: ", fmt14] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Source: ", fmt18] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Cached: ", fmt22] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (arg0) "get" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [.str "loader"])) ([]) ({ rt23 with heap := (rt23).heap.push (.list ([.str (String.join (([Val.str "Target: ", fmt10] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Origin: ", fmt14] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Source: ", fmt18] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Cached: ", fmt22] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt28) (call27) false) →
    (ConcreteMethodRead (rt28) (arg0) "get" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [.str "error"])) ([]) (rt28) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt35) (call34) true) →
    (ConcreteMethodRead (rt35) (.ref (rt23).heap.size) "append" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [call34])) ([]) (rt35) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteMethodRead (rt42) (.ref (rt23).heap.size) "append" (m44)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [.str ""])) ([]) (rt42) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    (ConcreteMethodRead (rt47) (.str "\n") "join" (m49)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [.ref (rt23).heap.size])) ([]) (rt47) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 72) f none rt = .ok (call51) { rt52 with pyRecursionRemaining := (rt52).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt7 rt11 rt15 rt19 rt23 rt28 rt35 rt42 rt47 rt52 arg0 res1 m4 call6 fmt10 res12 fmt14 res16 fmt18 res20 fmt22 m25 call27 m32 call34 m39 call41 m44 call46 m49 call51 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 htr_9 hp_10 hp_11 hfm_12 hbo_13 hp_14 hfm_15 hbo_16 hp_17 hfm_18 hbo_19 hp_20 hfm_21 hp_22 hgm_23 hcall_1 hp_27 hp_28 htr_29 hgm_30 hcall_2 hp_34 hp_35 htr_36 hgm_37 hcall_3 hp_41 hgm_42 hcall_4 hp_46 hgm_47 hcall_5 hp_51
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt13 := rt11
  let rt17 := rt15
  let rt21 := rt19
  let rt24 := { rt23 with heap := (rt23).heap.push (.list ([.str (String.join (([Val.str "Target: ", fmt10] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Origin: ", fmt14] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Source: ", fmt18] : List Val).map fun | Val.str sv => sv | _ => "")), .str (String.join (([Val.str "Cached: ", fmt22] : List Val).map fun | Val.str sv => sv | _ => ""))] : List Val).toArray) }
  let rt30 := rt28
  let rt31 := rt30
  let rt37 := rt35
  let rt38 := rt37
  let rt43 := rt42
  let rt48 := rt47
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__render_details_for_cli_L3428_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt28 rt30 rt31 rt35 rt37 rt38 rt42 rt43 rt47 rt48 rt52 arg0 res1 m4 .null call6 fmt10 res12 fmt14 res16 fmt18 res20 fmt22 m25 .null call27 m32 .null call34 m39 .null call41 m44 .null call46 m49 .null call51
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) hp_10 hp_11 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) hp_20 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_21) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_27 hp_28 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_46 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_51

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt23 : Rt) (rt29 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (k_6 : Val) (k_7 : Val) (k_8 : Val) (k_9 : Val) (k_11 : Val) (k_16 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg6 : Val) (arg5 : Val) (arg7 : Val) (callkw8 : Val) (g10 : Val) (arg0 : Val) (call12 : Val) (g16 : Val) (g18 : Val) (a21 : Val) (call22 : Val) (a27 : Val) (call28 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_from_callable_L2429_code k_1 k_3 k_4 k_6 k_7 k_8 k_9 k_11 k_16)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "functools" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "partial" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_signature_from_callable" (g5)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [g5, arg1, arg2, arg3, arg4, arg6, arg5, arg7])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "callable" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteGlobalRead (rt13) f "isinstance" (g16)) →
    (ConcreteGlobalRead (rt13) f "types" (g18)) →
    (ConcreteAttrRead2 (rt13) (g18) "MethodType" (a21)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [arg0, a21])) ([]) (rt13) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteTruthy (rt23) (call22) true) →
    (ConcreteAttrRead2 (rt23) (arg0) "__func__" (a27)) →
    (ConcreteExtCall2 ext (callkw8) ((withSelf (.null) [a27])) ([]) (rt23) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteTruthy (rt29) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt9 rt13 rt23 rt29 k_1 k_3 k_4 k_6 k_7 k_8 k_9 k_11 k_16 g1 a4 g5 arg1 arg2 arg3 arg4 arg6 arg5 arg7 callkw8 g10 arg0 call12 g16 g18 a21 call22 a27 call28 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hga_9 hlg_10 hp_11 hcall_0 hp_15 hp_16 hlg_17 hcall_1 hp_21 htr_22 hlg_23 hlg_24 hga_25 hcall_2 hp_29 htr_30 hga_31 hcall_3 hp_35 hp_36 htr_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt20 := rt19
  let rt25 := rt23
  let rt26 := rt25
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_from_callable_L2429_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt23 rt25 rt26 rt29 rt31 k_1 k_3 k_4 k_6 k_7 k_8 k_9 k_11 k_16 g1 a4 g5 arg1 arg2 arg3 arg4 arg6 arg5 arg7 callkw8 g10 arg0 call12 g16 g18 a21 call22 a27 call28 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt16 : Rt) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_7 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (g7 : Val) (call9 : Val) (g13 : Val) (arg0 : Val) (arg2 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_from_function_L2323_code k_3 k_4 k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isfunction" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteGlobalRead (rt4) f "getattr" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1, .str "__text_signature__", .none])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteGlobalRead (rt10) f "_signature_fromstr" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0, arg1, call9, arg2])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt4 rt10 rt16 k_3 k_4 k_5 k_7 g1 arg1 call3 g7 call9 g13 arg0 arg2 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hcall_1 hp_14 hp_15 htr_16 hlg_17 hcall_2 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_from_function_L2323_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 k_3 k_4 k_5 k_7 g1 arg1 call3 g7 call9 g13 arg0 arg2 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_get_partial_L1956_code k_2 k_3 k_4 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "parameters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 k_2 k_3 k_4 k_5 k_6 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_get_partial_L1956_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 k_4 k_5 k_6 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_2 : Val) (k_3 : Val) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_get_user_defined_method_L1926_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "__new__") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr_static" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0, arg1, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call5 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt6 k_2 k_3 arg1 g3 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hcall_0 hp_7 hp_8 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_inspect_py__signature_get_user_defined_method_L1926_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 k_2 k_3 arg1 g3 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv4Address_is_private_L1322_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "any" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt1 rt3 k_1 k_2 arg0 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv4Address_is_private_L1322_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 k_2 arg0 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_2 : Val) (arg5 : Val) (arg0 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv4Network___init___L1499_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) } = rt1) →
    (5 < f.fast.size) →
    (ConcreteMethodErr (rt1) (rt3) (arg0) "_split_addr_prefix" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 4 } (ev2) (rt3))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt1 rt3 k_2 arg5 arg0 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv4Network___init___L1499_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 arg5 arg0 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv6Address_sixtofour_L2194_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ip" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 9 (a2) (Val.int 112) (res3)) →
    (ConcreteCompare 119 (res3) (.int (8194)) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt arg0 a2 res3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv6Address_sixtofour_L2194_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv6Address_teredo_L2179_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ip" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 9 (a2) (Val.int 96) (res3)) →
    (ConcreteCompare 119 (res3) (.int (536936448)) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P f rt arg0 a2 res3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv6Address_teredo_L2179_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_2 : Val) (arg5 : Val) (arg0 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv6Network___init___L2298_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) } = rt1) →
    (5 < f.fast.size) →
    (ConcreteMethodErr (rt1) (rt3) (arg0) "_split_addr_prefix" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 4 } (ev2) (rt3))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt1 rt3 k_2 arg5 arg0 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py_IPv6Network___init___L2298_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_2 arg5 arg0 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (cf2 : Val) (arg1 : Val) (g5 : Val) (g7 : Val) (arg0 : Val) (call9 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseAddress___format___L613_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "format" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call9, arg1])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt10 rt12 cf2 arg1 g5 g7 arg0 call9 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 htr_5 hlg_6 hlg_7 hcall_0 hp_11 hcall_1 hp_15
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseAddress___format___L613_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 arg1 g5 g7 arg0 call9 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard160_bridge_count : Nat := 75
def shard160_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard160_bridge_thm : shard160_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-160"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["libBridgesExt_shard_160"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (48 ok, 27 err; 35 pure, 40 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt160.lean"
    status := .proven
    prop := ``shard160_bridge_spec
    thm := some ``shard160_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt160
