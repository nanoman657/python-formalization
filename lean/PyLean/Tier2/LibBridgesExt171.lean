import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22bb
import PyLean.Bytecode.Wave22bc
import PyLean.Bytecode.Wave22bd
import PyLean.Bytecode.Wave22be

/-!
PyLean.Tier2.LibBridgesExt171 — Auto-generated ConcreteBridgeExt2 Shards (Shard 171, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt171

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt19 : Rt) (rt25 : Rt) (rt27 : Rt) (rt33 : Rt) (rt38 : Rt) (k_3 : Val) (k_4 : Val) (arg2 : Val) (m2 : Val) (call4 : Val) (res6 : Val) (mod8 : Val) (impv10 : Val) (arg0 : Val) (call12 : Val) (g14 : Val) (a17 : Val) (call18 : Val) (g20 : Val) (g22 : Val) (call24 : Val) (call26 : Val) (g30 : Val) (call32 : Val) (g34 : Val) (arg1 : Val) (callkw37 : Val) (kw36 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bb.w22bb_Lib_runpy_py_run_path_L267_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "rpartition" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteBinOp2 (rt5) 26 (call4) (Val.int 0) (res6)) →
    (3 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "pkgutil" (k_3) (Val.int 0) (rt5) (rt9) (mod8)) →
    (ConcreteExtIsLazyImport ext (mod8) (rt9) (rt9) false) →
    (ConcreteExtImportFrom ext (mod8) "get_importer" (rt9) (rt11) (impv10)) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (impv10) ((withSelf (.null) [arg0])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "os" (g14)) →
    (ConcreteAttrRead2 (rt13) (g14) "fsdecode" (a17)) →
    (ConcreteExtCall2 ext (a17) ((withSelf (.null) [arg0])) ([]) (rt13) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt19) f "isinstance" (g20)) →
    (ConcreteGlobalRead (rt19) f "type" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [.none])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [call12, call24])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) true) →
    (ConcreteGlobalRead (rt27) f "_get_code_from_file" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [call18, arg2])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt33) f "_run_module_code" (g34)) →
    (kwNames (k_4) (rt33) = .ok kw36 (rt33)) →
    (ConcreteExtCall2 ext (g34) ((withSelf (.null) [call32, arg1, arg2, res6, call18])) (kw36) (rt33) (rt38) (callkw37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (callkw37) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt5 rt9 rt11 rt13 rt19 rt25 rt27 rt33 rt38 k_3 k_4 arg2 m2 call4 res6 mod8 impv10 arg0 call12 g14 a17 call18 g20 g22 call24 call26 g30 call32 g34 arg1 callkw37 kw36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hbo_9 hp_10 him_11 hlz_12 hif_13 hp_14 hcall_1 hp_18 hp_19 hlg_20 hga_21 hcall_2 hp_25 hp_26 hlg_27 hlg_28 hcall_3 hp_32 hcall_4 hp_36 htr_37 hlg_38 hcall_5 hp_42 hp_43 hlg_44 hp_45 hcall_6 hp_49
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt15 := rt13
  let rt16 := rt15
  let rt21 := rt19
  let rt23 := rt21
  let rt29 := rt27
  let rt31 := rt29
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22bb.w22bb_Lib_runpy_py_run_path_L267_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt38 k_3 k_4 arg2 m2 .null call4 res6 mod8 impv10 arg0 call12 g14 a17 call18 g20 g22 call24 call26 g30 call32 g34 arg1 callkw37 kw36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_11 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_12) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_13) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) hp_45 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (g3 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bb.w22bb_Lib_secrets_py_randbelow_L25_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 58 (arg0) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_sysrand" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "_randbelow" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt9 arg0 g3 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hlg_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bb.w22bb_Lib_secrets_py_randbelow_L25_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 arg0 g3 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt15 : Rt) (rt19 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (dv12 : Val) (sup14 : Val) (sa16 : Val) (call18 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_DevpollSelector_close_L481_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_selector" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "close" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "super" (g10)) →
    (cellGet (cf2) (rt9) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g10) ((if (5 &&& 2 != 0) || (g10 == .cls "super") then [dv12, arg0] else [])) ([]) (rt13) (rt15) (sup14)) →
    (ConcreteAttrRead2 (rt15) (sup14) "close" (sa16)) →
    (ConcreteExtCall2 ext (sa16) ((withSelf (.null) [])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt9 rt13 rt15 rt19 cf2 arg0 a4 m6 call8 g10 dv12 sup14 sa16 call18 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hlg_10 hp_11 hp_12 hcall_1 hga_14 hcall_2 hp_18
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt11 := rt9
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_DevpollSelector_close_L481_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 cf2 arg0 a4 m6 .null call8 g10 dv12 sup14 sa16 call18 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 hp_12 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_EpollSelector_select_L435_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 58 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 11 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcme_2
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_EpollSelector_select_L435_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_2)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector___init___L491_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector___init___L491_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt15 : Rt) (rt19 : Rt) (cf2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (dv12 : Val) (sup14 : Val) (sa16 : Val) (call18 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_close_L563_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_selector" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "close" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "super" (g10)) →
    (cellGet (cf2) (rt9) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g10) ((if (5 &&& 2 != 0) || (g10 == .cls "super") then [dv12, arg0] else [])) ([]) (rt13) (rt15) (sup14)) →
    (ConcreteAttrRead2 (rt15) (sup14) "close" (sa16)) →
    (ConcreteExtCall2 ext (sa16) ((withSelf (.null) [])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt9 rt13 rt15 rt19 cf2 arg0 a4 m6 call8 g10 dv12 sup14 sa16 call18 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hlg_10 hp_11 hp_12 hcall_1 hga_14 hcall_2 hp_18
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt11 := rt9
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_close_L563_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 cf2 arg0 a4 m6 .null call8 g10 dv12 sup14 sa16 call18 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 hp_12 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call11 : Val) (g13 : Val) (res15 : Val) (g19 : Val) (res21 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_register_L499_code)) →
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
    (6 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "register" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "EVENT_READ" (g13)) →
    (ConcreteBinOp2 (rt12) 1 (arg2) (g13) (res15)) →
    (ConcreteTruthy (rt12) (res15) false) →
    (ConcreteGlobalRead (rt12) f "EVENT_WRITE" (g19)) →
    (ConcreteBinOp2 (rt12) 1 (arg2) (g19) (res21)) →
    (ConcreteTruthy (rt12) (res21) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 arg2 arg3 call11 g13 res15 g19 res21 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hp_8 hp_9 hcall_0 hga_11 hcall_1 hp_15 hp_16 hlg_17 hbo_18 htr_19 hlg_20 hbo_21 htr_22
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_register_L499_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 cf2 g3 dv5 arg0 sup7 sa9 arg1 arg2 arg3 call11 g13 res15 g19 res21 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 hp_9 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_select_L540_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "max" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_select_L540_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (a14 : Val) (g15 : Val) (res17 : Val) (a22 : Val) (g23 : Val) (res25 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_unregister_L517_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "unregister" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (call11) "events" (a14)) →
    (ConcreteGlobalRead (rt12) f "EVENT_READ" (g15)) →
    (ConcreteBinOp2 (rt12) 1 (a14) (g15) (res17)) →
    (ConcreteTruthy (rt12) (res17) false) →
    (ConcreteAttrRead2 (rt12) (call11) "events" (a22)) →
    (ConcreteGlobalRead (rt12) f "EVENT_WRITE" (g23)) →
    (ConcreteBinOp2 (rt12) 1 (a22) (g23) (res25)) →
    (ConcreteTruthy (rt12) (res25) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a14 g15 res17 a22 g23 res25 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13 hp_14 hga_15 hlg_16 hbo_17 htr_18 hga_19 hlg_20 hbo_21 htr_22
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt20 := rt18
  let rt21 := rt20
  let rt24 := rt21
  let rt26 := rt24
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_KqueueSelector_unregister_L517_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt21 rt24 rt26 rt28 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a14 g15 res17 a22 g23 res25 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_SelectSelector_select_L310_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_select" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 24 } (ev1) (rt2))) f "InterruptedError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 24 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 24 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 24 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 rt5 rt7 arg1 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgme_5 hlg_6 hp_7 hp_8
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 24 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py_SelectSelector_select_L310_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg1 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt18 : Rt) (rt23 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (res8 : Val) (arg2 : Val) (a11 : Val) (m15 : Val) (call17 : Val) (m20 : Val) (arg3 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__BaseSelectorImpl_modify_L258_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fd_to_key" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fileobj_lookup" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteBinOp2 (rt7) 26 (a2) (call6) (res8)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (res8) "events" (a11)) →
    (ConcreteCompare 119 (arg2) (a11) (.bool true)) →
    (ConcreteMethodRead (rt7) (arg0) "unregister" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg1])) ([]) (rt7) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteMethodRead (rt18) (arg0) "register" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt7 rt18 rt23 k_1 arg0 a2 m4 arg1 call6 res8 arg2 a11 m15 call17 m20 arg3 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hbo_10 hp_11 hga_12 hcm_13 hgm_14 hcall_1 hp_18 hgm_19 hcall_2 hp_23 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt14 := rt12
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__BaseSelectorImpl_modify_L258_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt14 rt18 rt19 rt23 k_1 arg0 a2 m4 .null arg1 call6 res8 arg2 a11 m15 .null call17 m20 .null arg3 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (m7 : Val) (arg1 : Val) (call9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__BaseSelectorImpl_unregister_L251_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fd_to_key" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "pop" (m4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fileobj_lookup" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt10 rt12 arg0 a2 m4 m7 arg1 call9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hgm_4 hcall_0 hp_8 hcall_1 hp_12 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__BaseSelectorImpl_unregister_L251_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt10 rt12 arg0 a2 m4 .null m7 .null arg1 call9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (k_1 : Val) (cf2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (res10 : Val) (arg2 : Val) (a13 : Val) (arg3 : Val) (a17 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__PollLikeSelector_modify_L361_code k_1)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fd_to_key" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fileobj_lookup" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 26 (a4) (call8) (res10)) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (res10) "events" (a13)) →
    (ConcreteCompare 119 (arg2) (a13) (.bool false)) →
    (ConcreteAttrRead2 (rt9) (res10) "data" (a17)) →
    (ConcreteCompare 119 (arg3) (a17) (.bool false)) →
    (ConcreteTruthy (rt9) (.bool false) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (res10) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt9 k_1 cf2 arg0 a4 m6 arg1 call8 res10 arg2 a13 arg3 a17 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hga_7 hgm_8 hcall_0 hp_12 hbo_13 hp_14 hp_15 hga_16 hcm_17 hga_18 hcm_19 htr_20
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt21 := rt18
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__PollLikeSelector_modify_L361_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt9 rt11 rt12 rt14 rt16 rt18 rt21 k_1 cf2 arg0 a4 m6 .null arg1 call8 res10 arg2 a13 arg3 a17 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__PollLikeSelector_select_L385_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_selector" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 52 } (ev1) (rt2))) f "InterruptedError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 52 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 21) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 52 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 52 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 rt5 rt7 arg1 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgae_5 hlg_6 hp_7 hp_8
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 52 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__PollLikeSelector_select_L385_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg1 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__fileobj_to_fd_L21_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (1 < f.fast.size) →
    (ConcreteCompare 18 (arg0) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 g1 arg0 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hp_8 hcm_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_selectors_py__fileobj_to_fd_L21_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 g1 arg0 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shelve_py_BsdDbShelf_set_location_L210_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "dict" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shelve_py_BsdDbShelf_set_location_L210_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex___init___L17_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "collections" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex___init___L17_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex_get_token_L99_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pushback" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pushback" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "popleft" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "debug" (a13)) →
    (ConcreteCompare 188 (a13) (Val.int 1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt11 arg0 a2 a6 m8 call10 a13 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hga_10 hcm_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex_get_token_L99_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt14 arg0 a2 a6 m8 .null call10 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex_push_token_L70_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (a2)) →
    (ConcreteCompare 188 (a2) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pushback" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "appendleft" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt11 arg0 a2 a6 m8 arg1 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex_push_token_L70_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 arg0 a2 a6 m8 .null arg1 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt14 : Rt) (rt20 : Rt) (mod1 : Val) (arg1 : Val) (res3 : Val) (g7 : Val) (arg0 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex_sourcehook_L277_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "os.path" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt2) 26 (arg1) (Val.int 0) (res3)) →
    (ConcreteCompare 88 (res3) (.str "\"") (.bool false)) →
    (ConcreteGlobalRead (rt2) f "isinstance" (g7)) →
    (ConcreteAttrRead2 (rt2) (arg0) "infile" (a10)) →
    (ConcreteGlobalRead (rt2) f "str" (g11)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a10, g11])) ([]) (rt2) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "open" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg1, .str "r"])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.ref (rt20).heap.size) { { rt20 with heap := (rt20).heap.push (.tuple ([arg1, call19] : List Val).toArray) } with pyRecursionRemaining := ({ rt20 with heap := (rt20).heap.push (.tuple ([arg1, call19] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt2 rt14 rt20 mod1 arg1 res3 g7 arg0 a10 g11 call13 g17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hbo_4 hcm_5 hlg_6 hga_7 hlg_8 hcall_0 hp_12 htr_13 hlg_14 hcall_1 hp_18
  let rt4 := rt2
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shlex_py_shlex_sourcehook_L277_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 rt12 rt14 rt16 rt18 rt20 mod1 arg1 res3 g7 arg0 a10 g11 call13 g17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (k_5 : Val) (arg4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__copytree_L545_code k_1 k_3 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[4]? = some arg4) →
    ((arg4 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 k_1 k_3 k_5 arg4 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__copytree_L545_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_3 k_5 arg4 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val) (g8 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__determine_linux_fastcopy_blocksize_L118_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "max" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "OSError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) f "sys" (g8)) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (g8) "maxsize" (a11)) →
    (ConcreteCompare 18 (a11) (.int (4294967296)) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.int (134217728)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 g8 a11 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hcm_7
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__determine_linux_fastcopy_blocksize_L118_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt12 ev1 g3 g8 a11
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt14 : Rt) (rt21 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (callkw20 : Val) (kw19 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__fastcopy_copy_file_range_L137_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileno" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg1) "fileno" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_determine_linux_fastcopy_blocksize" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call4])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "os" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "copy_file_range" (a18)) →
    (kwNames (k_1) (rt14) = .ok kw19 (rt14)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [call4, call9, call13, Val.int 0])) (kw19) (rt14) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteCompare 88 (callkw20) (Val.int 0) (.bool true)) →
    (ConcreteCompare 88 (Val.int 0) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt5 rt10 rt14 rt21 k_1 arg0 m2 call4 arg1 m7 call9 g11 call13 g15 a18 callkw20 kw19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 hp_19 hp_20 hlg_21 hga_22 hp_23 hcall_3 hp_27 hp_28 hcm_29 hcm_30
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt22 := rt21
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__fastcopy_copy_file_range_L137_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 rt17 rt21 rt22 rt24 k_1 arg0 m2 .null call4 arg1 m7 .null call9 g11 call13 g15 a18 callkw20 kw19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 hp_28 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_29) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_30)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt14 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__fastcopy_sendfile_L178_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileno" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg1) "fileno" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_determine_linux_fastcopy_blocksize" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call4])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "os" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "sendfile" (a18)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [call9, call4, Val.int 0, call13])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteCompare 88 (call19) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 rt10 rt14 rt20 arg0 m2 call4 arg1 m7 call9 g11 call13 g15 a18 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 hp_19 hp_20 hlg_21 hga_22 hcall_3 hp_26 hp_27 hcm_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__fastcopy_sendfile_L178_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 rt17 rt20 rt21 arg0 m2 .null call4 arg1 m7 .null call9 g11 call13 g15 a18 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_28)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt21 : Rt) (rt27 : Rt) (rt29 : Rt) (rt30 : Rt) (rt34 : Rt) (rt36 : Rt) (rt37 : Rt) (rt39 : Rt) (rt40 : Rt) (k_12 : Val) (k_14 : Val) (arg5 : Val) (arg6 : Val) (arg17 : Val) (arg18 : Val) (arg2 : Val) (mod5 : Val) (arg0 : Val) (res9 : Val) (res11 : Val) (g13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (arg7 : Val) (g24 : Val) (dv26 : Val) (call28 : Val) (g31 : Val) (dv33 : Val) (call35 : Val) (fn38 : Val) (arg4 : Val) (arg8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__make_tarball_L1003_code k_12 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    (f.fast[17]? = some arg17) →
    (f.fast[18]? = some arg18) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) } = rt1) →
    (5 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg6)) } = rt2) →
    (6 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg17)) } = rt3) →
    (17 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg18)) } = rt4) →
    (18 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    (9 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "tarfile" (.none) (Val.int 0) (rt4) (rt6) (mod5)) →
    (10 < f.fast.size) →
    (ConcreteTruthy (rt6) (arg2) false) →
    (11 < f.fast.size) →
    (ConcreteBinOp2 (rt6) 0 (arg0) (.str ".tar") (res9)) →
    (ConcreteBinOp2 (rt6) 0 (res9) (.str "") (res11)) →
    (12 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "os" (g13)) →
    (ConcreteAttrRead2 (rt6) (g13) "path" (a16)) →
    (ConcreteMethodRead (rt6) (a16) "dirname" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [res11])) ([]) (rt6) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (13 < f.fast.size) →
    (ConcreteTruthy (rt21) (call20) false) →
    ((arg7 : Val) = Val.none) →
    (ConcreteGlobalRead (rt21) f "_get_uid" (g24)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt21) = .ok dv26 rt27) →
    ((dv26 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [dv26])) ([]) (rt27) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (cellSet (Val.ref (rt3).heap.size) (call28) (rt29) = .ok () rt30) →
    (ConcreteGlobalRead (rt30) f "_get_gid" (g31)) →
    (cellGet (Val.ref (rt1).heap.size) (rt30) = .ok dv33 rt34) →
    ((dv33 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [dv33])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (cellSet (Val.ref (rt2).heap.size) (call35) (rt36) = .ok () rt37) →
    ((makeFuncBody P f.globals f.builtins (k_12) : RM Val) ({ rt37 with heap := (rt37).heap.push (.tuple ([Val.ref (rt2).heap.size, Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt3).heap.size] : List Val).toArray) }) = .ok fn38 rt39) →
    ((setFuncAttrBody 8 (.ref (rt37).heap.size) (fn38) : RM Unit) (rt39) = .ok () rt40) →
    (14 < f.fast.size) →
    (ConcreteTruthy (rt40) (arg4) true) →
    ((arg8 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 61) f none rt = .ok (res11) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt6 rt21 rt27 rt29 rt30 rt34 rt36 rt37 rt39 rt40 k_12 k_14 arg5 arg6 arg17 arg18 arg2 mod5 arg0 res9 res11 g13 a16 m18 call20 arg7 g24 dv26 call28 g31 dv33 call35 fn38 arg4 arg8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 him_19 hp_20 htr_21 hp_22 hbo_23 hbo_24 hp_25 hlg_26 hga_27 hgm_28 hcall_0 hp_32 hp_33 htr_34 hp_35 hlg_36 hp_37 hp_38 hcall_1 hp_42 hp_43 hlg_44 hp_45 hp_46 hcall_2 hp_50 hp_51 hp_52 hp_53 hp_54 htr_55 hp_56
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  let rt23 := rt21
  let rt25 := rt23
  let rt32 := rt30
  let rt42 := rt40
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__make_tarball_L1003_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt21 rt23 rt25 rt27 rt29 rt30 rt32 rt34 rt36 rt37 rt39 rt40 rt42 k_12 k_14 arg5 arg6 arg17 arg18 arg2 mod5 arg0 res9 res11 g13 a16 m18 .null call20 arg7 g24 dv26 call28 g31 dv33 call35 fn38 arg4 arg8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_19 fr)) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) hp_22 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_32 hp_33 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) hp_37 hp_38 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_42 hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) hp_45 hp_46 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_50 hp_51 hp_52 hp_53 hp_54 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_55) hp_56

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (a12 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__rmtree_safe_fd_L714_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "os" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "lstat" (a12)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ { rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) }).heap.push (.list ([.ref (rt6).heap.size] : List Val).toArray) }) (.ref ({ rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) }).heap.size) false) →
    (ConcreteTruthy ({ { rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) }).heap.push (.list ([.ref (rt6).heap.size] : List Val).toArray) }) (.ref ({ rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) }).heap.size) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { { { rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) }).heap.push (.list ([.ref (rt6).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) } with heap := ({ rt6 with heap := (rt6).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) }).heap.push (.list ([.ref (rt6).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt6 g1 arg0 g3 call5 g9 a12 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hp_11 htr_12 htr_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := { { rt11 with heap := (rt11).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) } with heap := ({ rt11 with heap := (rt11).heap.push (.tuple ([a12, arg1, arg0, .none] : List Val).toArray) }).heap.push (.list ([.ref (rt11).heap.size] : List Val).toArray) }
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__rmtree_safe_fd_L714_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 g1 arg0 g3 call5 g9 a12 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__rmtree_safe_fd_step_L733_code k_1 k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "pop" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 k_1 k_2 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__rmtree_safe_fd_step_L733_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_3 : Val) (k_4 : Val) (arg2 : Val) (arg1 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__rmtree_unsafe_L669_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss (rt1) (rt3) f "NotImplementedError" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 7 } (ev2) (rt3))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt1 rt3 k_3 k_4 arg2 arg1 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlge_5
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py__rmtree_unsafe_L669_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_3 k_4 arg2 arg1 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_5)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt17 : Rt) (rt24 : Rt) (rt29 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (g12 : Val) (g14 : Val) (call16 : Val) (g20 : Val) (arg0 : Val) (arg2 : Val) (callkw23 : Val) (g25 : Val) (callkw28 : Val) (kw22 : List String) (kw27 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copy2_L493_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "isdir" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) false) →
    (ConcreteGlobalRead (rt9) f "hasattr" (g12)) →
    (ConcreteGlobalRead (rt9) f "_winapi" (g14)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [g14, .str "CopyFile2"])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) false) →
    (ConcreteGlobalRead (rt17) f "copyfile" (g20)) →
    (kwNames (k_2) (rt17) = .ok kw22 (rt17)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [arg0, arg1, arg2])) (kw22) (rt17) (rt24) (callkw23)) →
    (rt24.pendingExc = .null) →
    (ConcreteGlobalRead (rt24) f "copystat" (g25)) →
    (kwNames (k_2) (rt24) = .ok kw27 (rt24)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [arg0, arg1, arg2])) (kw27) (rt24) (rt29) (callkw28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (arg1) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt9 rt17 rt24 rt29 k_2 g1 a4 m6 arg1 call8 g12 g14 call16 g20 arg0 arg2 callkw23 g25 callkw28 kw22 kw27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9 htr_10 hlg_11 hlg_12 hcall_1 hp_16 htr_17 hlg_18 hp_19 hcall_2 hp_23 hlg_24 hp_25 hcall_3 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt19 := rt17
  let rt21 := rt19
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copy2_L493_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt24 rt26 rt29 k_2 g1 a4 m6 .null arg1 call8 g12 g14 call16 g20 arg0 arg2 callkw23 g25 callkw28 kw22 kw27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copyfile_L283_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copyfile_L283_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg2 : Val) (arg0 : Val) (a4 : Val) (arg1 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copyfileobj_L249_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "read" (a4)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "write" (a6)) →
    (4 < f.fast.size) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt8 arg2 arg0 a4 arg1 a6 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hga_4 hp_5 hga_6 hp_7 hcall_0 hp_11 hp_12 htr_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copyfileobj_L249_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 arg2 arg0 a4 arg1 a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_4 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (k_10 : Val) (k_14 : Val) (arg9 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copystat_L409_code k_4 k_5 k_6 k_7 k_10 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[9]? = some arg9) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg9)) } = rt1) →
    (9 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "sys" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt1 rt3 k_4 k_5 k_6 k_7 k_10 k_14 arg9 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_copystat_L409_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_4 k_5 k_6 k_7 k_10 k_14 arg9 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_get_archive_formats_L1161_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_ARCHIVE_FORMATS" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_get_archive_formats_L1161_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_get_unpack_formats_L1262_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_UNPACK_FORMATS" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_get_unpack_formats_L1262_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_make_archive_L1195_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_make_archive_L1195_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (k_6 : Val) (arg2 : Val) (arg6 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (arg4 : Val) (call7 : Val) (arg1 : Val) (fn11 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_rmtree_L811_code k_2 k_3 k_4 k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg6)) } = rt2) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "sys" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "audit" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [.str "shutil.rmtree", arg0, arg4])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (arg1) true) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) (rt8) = .ok fn11 rt12) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "_rmtree_impl" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0, arg4, fn11])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt1 rt2 rt8 rt12 rt16 k_2 k_3 k_4 k_5 k_6 arg2 arg6 g3 a6 arg0 arg4 call7 arg1 fn11 g13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 hga_10 hcall_0 hp_14 htr_15 hp_16 hp_17 hlg_18 hcall_1 hp_22
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_rmtree_L811_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 k_2 k_3 k_4 k_5 k_6 arg2 arg6 g3 a6 arg0 arg4 call7 arg1 fn11 g13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_unpack_archive_L1382_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sys" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bc.w22bc_Lib_shutil_py_unpack_archive_L1382_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (rt14 : Rt) (k_3 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (m6 : Val) (a9 : Val) (fmt10 : Val) (callkw13 : Val) (g15 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py___getattr___L1653_code k_3 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "ExecError") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (mod3) "_deprecated" (m6)) →
    (ConcreteAttrRead2 (rt4) (mod3) "_DEPRECATED_MSG" (a9)) →
    (∀ sv, (a9 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a9) (.null) (rt4) (rt11) (fmt10)) →
    (kwNames (k_3) (rt11) = .ok kw12 (rt11)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "shutil.ExecError", .str (String.join (([fmt10, Val.str "; it isn't raised by any shutil function."] : List Val).map fun | Val.str sv => sv | _ => "")), k_6])) (kw12) (rt11) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "RuntimeError" (g15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (g15) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt4 rt11 rt14 k_3 k_6 arg0 mod3 m6 a9 fmt10 callkw13 g15 kw12 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hp_3 hgm_4 hga_5 hp_6 hfm_7 hp_8 hcall_0 hp_12 hlg_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py___getattr___L1653_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt11 rt14 rt16 k_3 k_6 arg0 mod3 m6 .null a9 fmt10 callkw13 g15 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt21 : Rt) (k_5 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (call5 : Val) (g7 : Val) (g9 : Val) (call11 : Val) (g15 : Val) (a18 : Val) (arg3 : Val) (arg4 : Val) (callkw20 : Val) (kw19 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py_chown_L1467_code k_5)) →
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
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "shutil.chown", arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ((arg1 : Val) ≠ Val.none) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g7)) →
    (ConcreteGlobalRead (rt6) f "str" (g9)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1, g9])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) false) →
    ((arg2 : Val) = Val.none) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "os" (g15)) →
    (ConcreteAttrRead2 (rt12) (g15) "chown" (a18)) →
    (kwNames (k_5) (rt12) = .ok kw19 (rt12)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [arg0, arg1, .int (-1), arg3, arg4])) (kw19) (rt12) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 rt12 rt21 k_5 g1 a4 arg0 arg1 arg2 call5 g7 g9 call11 g15 a18 arg3 arg4 callkw20 kw19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hcall_0 hp_10 hp_11 hp_12 hp_13 hlg_14 hlg_15 hcall_1 hp_19 htr_20 hp_21 hp_22 hlg_23 hga_24 hp_25 hcall_2 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py_chown_L1467_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt21 k_5 g1 a4 arg0 arg1 arg2 call5 g7 g9 call11 g15 a18 arg3 arg4 callkw20 kw19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (rt19 : Rt) (rt29 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val) (g10 : Val) (g12 : Val) (a15 : Val) (res16 : Val) (call18 : Val) (g24 : Val) (a27 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py_get_terminal_size_L1507_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "int" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "KeyError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "ValueError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) (rt7) = .ok true rt9) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) f "int" (g10)) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) f "os" (g12)) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) (g12) "environ" (a15)) →
    (ConcreteBinOp2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) 26 (a15) (.str "LINES") (res16)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [res16])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 0) (Val.int 0) (.bool false)) →
    (ConcreteCompare 58 (call18) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt19) f "os" (g24)) →
    (ConcreteAttrRead2 (rt19) (g24) "terminal_size" (a27)) →
    (ConcreteExtCall2 ext (a27) ((withSelf (.null) [.ref (rt19).heap.size])) ([]) ({ rt19 with heap := (rt19).heap.push (.tuple ([Val.int 0, call18] : List Val).toArray) }) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt2 rt7 rt9 rt19 rt29 ev1 g3 g5 g10 g12 a15 res16 call18 g24 a27 call28 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hlg_2 hp_3 hp_4 hp_5 hlg_6 hlg_7 hga_8 hbo_9 hcall_0 hp_13 hp_14 hcm_15 hcm_16 hlg_17 hga_18 hcall_1 hp_22
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt6 := rt4
  let rt11 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)
  let rt13 := rt11
  let rt14 := rt13
  let rt17 := rt14
  let rt20 := rt19
  let rt22 := rt20
  let rt25 := rt22
  let rt26 := rt25
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py_get_terminal_size_L1507_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt11 rt13 rt14 rt17 rt19 rt20 rt22 rt25 rt26 rt29 ev1 g3 g5 g10 g12 a15 res16 call18 g24 a27 call28
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_6 : Val) (arg15 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py_which_L1571_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[15]? = some arg15) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg15)) } = rt1) →
    (15 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "isinstance" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt1 rt3 k_6 arg15 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_shutil_py_which_L1571_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_6 arg15 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_signal_py_pthread_sigmask_L70_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_signal" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_0 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_signal_py_pthread_sigmask_L70_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_signal_py_sigpending_L77_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_signal" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_signal_py_sigpending_L77_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_signal_py_valid_signals_L90_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_signal" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_signal_py_valid_signals_L90_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_StartupState_process_L463_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_extend_syspath" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_exec_imports" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_execute_start_entrypoints" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt5 rt10 rt15 arg0 m2 call4 m7 call9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hgm_11 hcall_2 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_StartupState_process_L463_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 arg0 m2 .null call4 m7 .null call9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_15

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt16 : Rt) (rt21 : Rt) (rt36 : Rt) (rt38 : Rt) (rt40 : Rt) (rt42 : Rt) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (g13 : Val) (call15 : Val) (m18 : Val) (call20 : Val) (g22 : Val) (a25 : Val) (g28 : Val) (a31 : Val) (m33 : Val) (call35 : Val) (arg0 : Val) (fmt37 : Val) (fmt39 : Val) (fmt41 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__get_path_L675_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "version_info" (a4)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [g7, .str "abiflags"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) false) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "_get_implementation" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt16) (call15) "lower" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "os" (g22)) →
    (ConcreteAttrRead2 (rt21) (g22) "name" (a25)) →
    (ConcreteCompare 88 (a25) (.str "nt") (.bool true)) →
    (ConcreteGlobalRead (rt21) f "sys" (g28)) →
    (ConcreteAttrRead2 (rt21) (g28) "winver" (a31)) →
    (ConcreteMethodRead (rt21) (a31) "replace" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [.str ".", .str ""])) ([]) (rt21) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) (rt36) (rt38) (fmt37)) →
    (∀ sv, (call15 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call15) (.null) (rt38) (rt40) (fmt39)) →
    (∀ sv, (call35 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call35) (.null) (rt40) (rt42) (fmt41)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.str (String.join (([fmt37, Val.str "\\", fmt39, fmt41, Val.str "\\site-packages"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt10 rt16 rt21 rt36 rt38 rt40 rt42 g1 a4 g5 g7 call9 g13 call15 m18 call20 g22 a25 g28 a31 m33 call35 arg0 fmt37 fmt39 fmt41 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hp_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hp_11 hlg_12 hcall_1 hp_16 hp_17 hgm_18 hcall_2 hp_22 hp_23 hlg_24 hga_25 hcm_26 hlg_27 hga_28 hgm_29 hcall_3 hp_33 hp_34 hp_35 hfm_36 hp_37 hfm_38 hp_39 hfm_40
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt17 := rt16
  let rt23 := rt21
  let rt24 := rt23
  let rt26 := rt24
  let rt29 := rt26
  let rt30 := rt29
  let rt32 := rt30
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__get_path_L675_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt21 rt23 rt24 rt26 rt29 rt30 rt32 rt36 rt38 rt40 rt42 g1 a4 g5 g7 call9 g13 call15 m18 .null call20 g22 a25 g28 a31 m33 .null call35 arg0 fmt37 fmt39 fmt41
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 hp_34 hp_35 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_36) hp_37 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_38) hp_39 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_40)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt15 : Rt) (rt21 : Rt) (rt25 : Rt) (rt37 : Rt) (rt39 : Rt) (rt41 : Rt) (k_12 : Val) (k_15 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (arg1 : Val) (call8 : Val) (g10 : Val) (fmt12 : Val) (call14 : Val) (g16 : Val) (a19 : Val) (call20 : Val) (g22 : Val) (call24 : Val) (g26 : Val) (a29 : Val) (res30 : Val) (g34 : Val) (arg2 : Val) (fmt36 : Val) (call40 : Val) (cv38 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__read_pthstart_file_L180_code k_12 k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "join" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "_trace" (g10)) →
    (∀ sv, (call8 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call8) (.null) (rt9) (rt13) (fmt12)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [.str (String.join (([Val.str "Reading startup configuration file: ", fmt12] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteGlobalRead (rt15) f "os" (g16)) →
    (ConcreteAttrRead2 (rt15) (g16) "lstat" (a19)) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [call8])) ([]) (rt15) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt21) f "getattr" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [call20, .str "st_flags", Val.int 0])) ([]) (rt21) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteGlobalRead (rt25) f "stat" (g26)) →
    (ConcreteAttrRead2 (rt25) (g26) "UF_HIDDEN" (a29)) →
    (ConcreteBinOp2 (rt25) 1 (call24) (a29) (res30)) →
    (ConcreteTruthy (rt25) (res30) true) →
    (ConcreteGlobalRead (rt25) f "_trace" (g34)) →
    (∀ sv, (arg2 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg2) (.null) (rt25) (rt37) (fmt36)) →
    (ConcreteExtRepr ext (call8) (rt37) (rt39) (.str cv38)) →
    (ConcreteExtCall2 ext (g34) ((withSelf (.null) [.str (String.join (([Val.str "Skipping hidden ", fmt36, Val.str " file: ", Val.str cv38] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt39) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.ref (rt41).heap.size) { { rt41 with heap := (rt41).heap.push (.tuple ([.none, call8] : List Val).toArray) } with pyRecursionRemaining := ({ rt41 with heap := (rt41).heap.push (.tuple ([.none, call8] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt9 rt13 rt15 rt21 rt25 rt37 rt39 rt41 k_12 k_15 g1 a4 m6 arg0 arg1 call8 g10 fmt12 call14 g16 a19 call20 g22 call24 g26 a29 res30 g34 arg2 fmt36 call40 cv38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hgm_5 hcall_0 hp_9 hp_10 hlg_11 hp_12 hfm_13 hcall_1 hp_17 hlg_18 hga_19 hcall_2 hp_23 hp_24 hlg_25 hcall_3 hp_29 hlg_30 hga_31 hbo_32 htr_33 hlg_34 hp_35 hfm_36 hrp_37 hcall_4 hp_41
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt17 := rt15
  let rt18 := rt17
  let rt23 := rt21
  let rt27 := rt25
  let rt28 := rt27
  let rt31 := rt28
  let rt33 := rt31
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__read_pthstart_file_L180_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt27 rt28 rt31 rt33 rt35 rt37 rt39 rt41 k_12 k_15 g1 a4 m6 .null arg0 arg1 call8 g10 fmt12 call14 g16 a19 call20 g22 call24 g26 a29 res30 g34 arg2 fmt36 call40 cv38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) hp_35 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_36) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_37) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (rt35 : Rt) (rt37 : Rt) (rt43 : Rt) (k_1 : Val) (k_6 : Val) (g1 : Val) (a4 : Val) (res5 : Val) (mod15 : Val) (g17 : Val) (m20 : Val) (g22 : Val) (a25 : Val) (res26 : Val) (g28 : Val) (a31 : Val) (res32 : Val) (call34 : Val) (call36 : Val) (g38 : Val) (a41 : Val) (call42 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__script_L1104_code k_1 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "argv" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (k_1) (res5)) →
    (1 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res5) true) →
    (6 < f.fast.size) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (res5) (.str "--user-base") false) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (res5) (.str "--user-site") false) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) false) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "textwrap" (.none) (Val.int 0) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt16) (mod15)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "print" (g17)) →
    (ConcreteMethodRead (rt16) (mod15) "dedent" (m20)) →
    (ConcreteGlobalRead (rt16) f "sys" (g22)) →
    (ConcreteAttrRead2 (rt16) (g22) "argv" (a25)) →
    (ConcreteBinOp2 (rt16) 26 (a25) (Val.int 0) (res26)) →
    (ConcreteGlobalRead (rt16) f "os" (g28)) →
    (ConcreteAttrRead2 (rt16) (g28) "pathsep" (a31)) →
    (ConcreteBinOp2 ({ rt16 with heap := (rt16).heap.push (.tuple ([res26, a31] : List Val).toArray) }) 6 (.str "    %s [--user-base] [--user-site]\n\n    Without arguments print some useful information\n    With arguments print the value of USER_BASE and/or USER_SITE separated\n    by '%s'.\n\n    Exit codes with --user-base or --user-site:\n      0 - user site directory is enabled\n      1 - user site directory is disabled by user\n      2 - user site directory is disabled by super user\n          or for security reasons\n     >2 - unknown error\n    ") (.ref (rt16).heap.size) (res32)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [res32])) ([]) ({ rt16 with heap := (rt16).heap.push (.tuple ([res26, a31] : List Val).toArray) }) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [call34])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteGlobalRead (rt37) f "sys" (g38)) →
    (ConcreteAttrRead2 (rt37) (g38) "exit" (a41)) →
    (ConcreteExtCall2 ext (a41) ((withSelf (.null) [Val.int 10])) ([]) (rt37) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt16 rt35 rt37 rt43 k_1 k_6 g1 a4 res5 mod15 g17 m20 g22 a25 res26 g28 a31 res32 call34 call36 g38 a41 call42 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hbo_3 hp_4 htr_5 hp_6 hct_7 hct_8 htr_9 him_10 hp_11 hlg_12 hgm_13 hlg_14 hga_15 hbo_16 hlg_17 hga_18 hbo_19 hcall_0 hp_23 hcall_1 hp_27 hlg_28 hga_29 hcall_2 hp_33
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := { rt8 with heap := (rt8).heap.push (.list ([] : List Val).toArray) }
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt19 := rt18
  let rt23 := rt19
  let rt24 := rt23
  let rt27 := rt24
  let rt29 := rt27
  let rt30 := rt29
  let rt33 := { rt30 with heap := (rt30).heap.push (.tuple ([res26, a31] : List Val).toArray) }
  let rt39 := rt37
  let rt40 := rt39
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__script_L1104_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt23 rt24 rt27 rt29 rt30 rt33 rt35 rt37 rt39 rt40 rt43 k_1 k_6 g1 a4 res5 mod15 g17 m20 .null g22 a25 res26 g28 a31 res32 call34 call36 g38 a41 call42
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) hp_6 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_10 fr)) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_23 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_33

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt30 : Rt) (rt32 : Rt) (rt41 : Rt) (rt44 : Rt) (rt48 : Rt) (rt57 : Rt) (rt66 : Rt) (rt68 : Rt) (rt70 : Rt) (k_4 : Val) (k_7 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g11 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (m20 : Val) (g22 : Val) (a25 : Val) (m27 : Val) (call29 : Val) (call31 : Val) (g33 : Val) (a36 : Val) (m38 : Val) (call40 : Val) (g42 : Val) (g45 : Val) (fn47 : Val) (g49 : Val) (a52 : Val) (m54 : Val) (call56 : Val) (g58 : Val) (a61 : Val) (m63 : Val) (call65 : Val) (call67 : Val) (call69 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__venv_L964_code k_4 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "environ" (a4)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "platform" (a8)) →
    (ConcreteCompare 88 (a8) (.str "darwin") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "executable" (a14)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g15)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g15) "path" (a18)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a18) "dirname" (m20)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g22)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g22) "path" (a25)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a25) "abspath" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [a14])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [call29])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt32) f "os" (g33)) →
    (ConcreteAttrRead2 (rt32) (g33) "path" (a36)) →
    (ConcreteMethodRead (rt32) (a36) "dirname" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [call31])) ([]) (rt32) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt41) f "sys" (g42)) →
    (ConcreteAttrWrite (rt41) (rt44) (g42) "_home" (.none)) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt44) f "next" (g45)) →
    ((makeFuncBody P f.globals f.builtins (k_4) : RM Val) (rt44) = .ok fn47 rt48) →
    (ConcreteGlobalRead (rt48) f "os" (g49)) →
    (ConcreteAttrRead2 (rt48) (g49) "path" (a52)) →
    (ConcreteMethodRead (rt48) (a52) "join" (m54)) →
    (ConcreteExtCall2 ext (m54) ((withSelf (.null) [call31, .str "pyvenv.cfg"])) ([]) (rt48) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteGlobalRead (rt57) f "os" (g58)) →
    (ConcreteAttrRead2 (rt57) (g58) "path" (a61)) →
    (ConcreteMethodRead (rt57) (a61) "join" (m63)) →
    (ConcreteExtCall2 ext (m63) ((withSelf (.null) [call40, .str "pyvenv.cfg"])) ([]) (rt57) (rt66) (call65)) →
    (rt66.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn47) ((withSelf (.ref (rt66).heap.size) [])) ([]) ({ rt66 with heap := (rt66).heap.push (.tuple ([call56, call65] : List Val).toArray) }) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [call67, .none])) ([]) (rt68) (rt70) (call69)) →
    (rt70.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt70) (call69) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 57) f none rt = .ok (.none) { rt70 with pyRecursionRemaining := (rt70).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt30 rt32 rt41 rt44 rt48 rt57 rt66 rt68 rt70 k_4 k_7 g1 a4 g5 a8 g11 a14 g15 a18 m20 g22 a25 m27 call29 call31 g33 a36 m38 call40 g42 g45 fn47 g49 a52 m54 call56 g58 a61 m63 call65 call67 call69 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hp_2 hlg_3 hga_4 hcm_5 hlg_6 hga_7 hp_8 hlg_9 hga_10 hgm_11 hlg_12 hga_13 hgm_14 hcall_0 hp_18 hcall_1 hp_22 hp_23 hlg_24 hga_25 hgm_26 hcall_2 hp_30 hp_31 hlg_32 hsa_33 hp_34 hlg_35 hp_36 hlg_37 hga_38 hgm_39 hcall_3 hp_43 hlg_44 hga_45 hgm_46 hcall_4 hp_50 hcall_5 hp_54 hcall_6 hp_58 hp_59 htr_60
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt19 := rt17
  let rt23 := rt19
  let rt24 := rt23
  let rt26 := rt24
  let rt34 := rt32
  let rt35 := rt34
  let rt37 := rt35
  let rt43 := rt41
  let rt46 := rt44
  let rt50 := rt48
  let rt51 := rt50
  let rt53 := rt51
  let rt59 := rt57
  let rt60 := rt59
  let rt62 := rt60
  let rt72 := rt70
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__venv_L964_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt12 rt13 rt16 rt17 rt19 rt23 rt24 rt26 rt30 rt32 rt34 rt35 rt37 rt41 rt43 rt44 rt46 rt48 rt50 rt51 rt53 rt57 rt59 rt60 rt62 rt66 rt68 rt70 rt72 k_4 k_7 g1 a4 g5 a8 g11 a14 g15 a18 m20 .null g22 a25 m27 .null call29 call31 g33 a36 m38 .null call40 g42 g45 fn47 g49 a52 m54 .null call56 g58 a61 m63 .null call65 call67 call69
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_50 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_54 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_58 hp_59 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_60)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_0 : Val) (k_2 : Val) (g1 : Val) (a4 : Val) (res5 : Val) (arg1 : Val) (res9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__warn_future_us_L87_code k_0 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "version_info" (a4)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (k_0) (res5)) →
    (ConcreteCompare 148 (res5) (arg1) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (k_0) (res9)) →
    (ConcreteCompare 88 (res9) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt k_0 k_2 g1 a4 res5 arg1 res9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hp_3 hbo_4 hcm_5 hbo_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py__warn_future_us_L87_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt7 rt10 rt11 k_0 k_2 g1 a4 res5 arg1 res9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_getsitepackages_L738_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_getsitepackages_L738_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt22 : Rt) (rt24 : Rt) (rt28 : Rt) (rt35 : Rt) (rt40 : Rt) (rt45 : Rt) (rt49 : Rt) (rt53 : Rt) (rt57 : Rt) (rt69 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (res5 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (a14 : Val) (g17 : Val) (g19 : Val) (call21 : Val) (call23 : Val) (g25 : Val) (call27 : Val) (g29 : Val) (m32 : Val) (call34 : Val) (m37 : Val) (call39 : Val) (m42 : Val) (call44 : Val) (g46 : Val) (call48 : Val) (g50 : Val) (call52 : Val) (g54 : Val) (call56 : Val) (g58 : Val) (a61 : Val) (a63 : Val) (g66 : Val) (call68 : Val) (g70 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_main_L1062_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a4) (k_1) (res5)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "removeduppaths" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "sys" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "path" (a14)) →
    (ConcreteCompare 119 (res5) (a14) (.bool false)) →
    (ConcreteGlobalRead (rt10) f "StartupState" (g17)) →
    (ConcreteGlobalRead (rt10) f "set" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [])) ([]) (rt10) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [call21])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "_venv" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [call23])) ([]) (rt24) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "ENABLE_USER_SITE" (g29)) →
    ((g29 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt28) (call23) "addusersitepackages" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt28) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteMethodRead (rt35) (call23) "addsitepackages" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [])) ([]) (rt35) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteMethodRead (rt40) (call23) "process" (m42)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [])) ([]) (rt40) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteGlobalRead (rt45) f "setquit" (g46)) →
    (ConcreteExtCall2 ext (g46) ((withSelf (.null) [])) ([]) (rt45) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    (ConcreteGlobalRead (rt49) f "setcopyright" (g50)) →
    (ConcreteExtCall2 ext (g50) ((withSelf (.null) [])) ([]) (rt49) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteGlobalRead (rt53) f "sethelper" (g54)) →
    (ConcreteExtCall2 ext (g54) ((withSelf (.null) [])) ([]) (rt53) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteGlobalRead (rt57) f "sys" (g58)) →
    (ConcreteAttrRead2 (rt57) (g58) "flags" (a61)) →
    (ConcreteAttrRead2 (rt57) (a61) "isolated" (a63)) →
    (ConcreteTruthy (rt57) (a63) true) →
    (ConcreteGlobalRead (rt57) f "execsitecustomize" (g66)) →
    (ConcreteExtCall2 ext (g66) ((withSelf (.null) [])) ([]) (rt57) (rt69) (call68)) →
    (rt69.pendingExc = .null) →
    (ConcreteGlobalRead (rt69) f "ENABLE_USER_SITE" (g70)) →
    (ConcreteTruthy (rt69) (g70) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt69 with pyRecursionRemaining := (rt69).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt10 rt22 rt24 rt28 rt35 rt40 rt45 rt49 rt53 rt57 rt69 k_1 g1 a4 res5 g7 call9 g11 a14 g17 g19 call21 call23 g25 call27 g29 m32 call34 m37 call39 m42 call44 g46 call48 g50 call52 g54 call56 g58 a61 a63 g66 call68 g70 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hbo_2 hp_3 hlg_4 hcall_0 hp_8 hlg_9 hga_10 hcm_11 hlg_12 hlg_13 hcall_1 hp_17 hcall_2 hp_21 hp_22 hlg_23 hcall_3 hp_27 hlg_28 hp_29 hgm_30 hcall_4 hp_34 hgm_35 hcall_5 hp_39 hgm_40 hcall_6 hp_44 hlg_45 hcall_7 hp_49 hlg_50 hcall_8 hp_54 hlg_55 hcall_9 hp_59 hlg_60 hga_61 hga_62 htr_63 hlg_64 hcall_10 hp_68 hlg_69 htr_70
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt20 := rt18
  let rt26 := rt24
  let rt30 := rt28
  let rt31 := rt30
  let rt36 := rt35
  let rt41 := rt40
  let rt47 := rt45
  let rt51 := rt49
  let rt55 := rt53
  let rt59 := rt57
  let rt60 := rt59
  let rt62 := rt60
  let rt65 := rt62
  let rt67 := rt65
  let rt71 := rt69
  let rt73 := rt71
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_main_L1062_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt35 rt36 rt40 rt41 rt45 rt47 rt49 rt51 rt53 rt55 rt57 rt59 rt60 rt62 rt65 rt67 rt69 rt71 rt73 k_1 g1 a4 res5 g7 call9 g11 a14 g17 g19 call21 call23 g25 call27 g29 m32 .null call34 m37 .null call39 m42 .null call44 g46 call48 g50 call52 g54 call56 g58 a61 a63 g66 call68 g70
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_39 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_49 (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_54 (concrete_loadGlobal_of_read _ _ _ _ hlg_55) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_59 (concrete_loadGlobal_of_read _ _ _ _ hlg_60) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_61) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_62) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_63) (concrete_loadGlobal_of_read _ _ _ _ hlg_64) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_68 (concrete_loadGlobal_of_read _ _ _ _ hlg_69) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_70)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt12 : Rt) (rt14 : Rt) (rt16 : Rt) (rt22 : Rt) (rt23 : Rt) (k_3 : Val) (k_7 : Val) (arg11 : Val) (arg12 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (mod11 : Val) (mod13 : Val) (mod15 : Val) (g19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_register_readline_L853_code k_3 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg11)) } = rt1) →
    (11 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg12)) } = rt2) →
    (12 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "sys" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "flags" (a6)) →
    (ConcreteAttrRead2 (rt2) (a6) "ignore_environment" (a8)) →
    (ConcreteTruthy (rt2) (a8) true) →
    (0 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "atexit" (.none) (Val.int 0) (rt2) (rt12) (mod11)) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "readline" (.none) (Val.int 0) (rt12) (rt14) (mod13)) →
    (2 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "rlcompleter" (.none) (Val.int 0) (rt14) (rt16) (mod15)) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt16) (.bool false) true) →
    (4 < f.fast.size) →
    ((mod13 : Val) = Val.none) →
    (ConcreteGlobalRead (rt16) f "gethistoryfile" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call21) (rt22) = .ok () rt23) →
    (ConcreteTruthy (rt23) (.bool false) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt1 rt2 rt12 rt14 rt16 rt22 rt23 k_3 k_7 arg11 arg12 g3 a6 a8 mod11 mod13 mod15 g19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hga_7 hga_8 htr_9 hp_10 him_11 hp_12 him_13 hp_14 him_15 hp_16 htr_17 hp_18 hp_19 hlg_20 hcall_0 hp_24 hp_25 htr_26
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  let rt18 := rt16
  let rt20 := rt18
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_register_readline_L853_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt7 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt23 rt25 k_3 k_7 arg11 arg12 g3 a6 a8 mod11 mod13 mod15 g19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) hp_10 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_11 fr)) hp_12 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_13 fr)) hp_14 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_15 fr)) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_24 hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_removeduppaths_L125_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_removeduppaths_L125_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_setcopyright_L807_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_sitebuiltins" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_setcopyright_L807_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_setquit_L791_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_setquit_L791_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt13 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_venv_L956_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StartupState" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_venv" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call3])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteMethodRead (rt8) (call3) "process" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (arg0) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt4 rt8 rt13 g1 arg0 call3 g5 call7 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hcall_1 hp_11 hgm_12 hcall_2 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_site_py_venv_L956_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 g1 arg0 call3 g5 call7 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (arg3 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (arg1 : Val) (arg2 : Val) (a10 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP__get_socket_L311_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ((arg3 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debuglevel" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "create_connection" (a8)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (arg0) "source_address" (a10)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg3, a10])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt12 arg3 arg0 a2 g5 a8 arg1 arg2 a10 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hcm_6 hlg_7 hga_8 hga_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := { rt7 with heap := (rt7).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP__get_socket_L311_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 arg3 arg0 a2 g5 a8 arg1 arg2 a10 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP__print_debug_L305_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "debuglevel" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP__print_debug_L305_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_7 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_auth_L623_code k_2 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "upper" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 k_2 k_7 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_auth_L623_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_7 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_connect_L321_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_connect_L321_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_data_L563_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "putcmd" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_data_L563_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_ehlo_L452_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrWriteErr (rt2) (rt5) (arg0) "esmtp_features" (mp1) (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 rt5 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_ehlo_L452_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_3)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt23 : Rt) (rt37 : Rt) (rt39 : Rt) (rt45 : Rt) (rt54 : Rt) (k_7 : Val) (k_9 : Val) (k_10 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (g8 : Val) (res10 : Val) (call12 : Val) (a17 : Val) (g20 : Val) (call22 : Val) (g24 : Val) (m29 : Val) (res31 : Val) (m34 : Val) (call36 : Val) (call38 : Val) (res40 : Val) (g42 : Val) (call44 : Val) (res46 : Val) (m51 : Val) (call53 : Val) (a56 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_getreply_L387_code k_7 k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "file" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "file" (a4)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a4) "readline" (m6)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "_MAXLINE" (g8)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) 0 (g8) (Val.int 1) (res10)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [res10])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteAttrRead2 (rt13) (arg0) "debuglevel" (a17)) →
    (ConcreteCompare 148 (a17) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt13) f "len" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [call12])) ([]) (rt13) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteGlobalRead (rt23) f "_MAXLINE" (g24)) →
    (ConcreteCompare 148 (call22) (g24) (.bool false)) →
    (ConcreteMethodRead (rt23) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m29)) →
    (ConcreteBinOp2 (rt23) 26 (call12) (k_7) (res31)) →
    (ConcreteMethodRead (rt23) (res31) "strip" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [.bytes [32, 9, 13, 10]])) ([]) (rt23) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [call36])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteBinOp2 (rt39) 26 (call12) (k_9) (res40)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt39) f "int" (g42)) →
    (ConcreteExtCall2 ext (g42) ((withSelf (.null) [res40])) ([]) (rt39) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteBinOp2 (rt45) 26 (call12) (k_10) (res46)) →
    (ConcreteCompare 119 (res46) (.bytes [45]) (.bool true)) →
    (ConcreteMethodRead (rt45) (.bytes [10]) "join" (m51)) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt45) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt54) (arg0) "debuglevel" (a56)) →
    (ConcreteCompare 148 (a56) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 70) f none rt = .ok (.ref (rt54).heap.size) { { rt54 with heap := (rt54).heap.push (.tuple ([call44, call53] : List Val).toArray) } with pyRecursionRemaining := ({ rt54 with heap := (rt54).heap.push (.tuple ([call44, call53] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt13 rt23 rt37 rt39 rt45 rt54 k_7 k_9 k_10 arg0 a2 a4 m6 g8 res10 call12 a17 g20 call22 g24 m29 res31 m34 call36 call38 res40 g42 call44 res46 m51 call53 a56 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hgm_5 hlg_6 hbo_7 hcall_0 hp_11 hp_12 htr_13 hga_14 hcm_15 hlg_16 hcall_1 hp_20 hlg_21 hcm_22 hgm_23 hbo_24 hgm_25 hcall_2 hp_29 hcall_3 hp_33 hbo_34 hp_35 hlg_36 hcall_4 hp_40 hp_41 hbo_42 hcm_43 hgm_44 hcall_5 hp_48 hp_49 hga_50 hcm_51
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt5
  let rt11 := rt9
  let rt15 := rt13
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt18
  let rt25 := rt23
  let rt26 := rt25
  let rt28 := rt26
  let rt32 := rt28
  let rt33 := rt32
  let rt41 := rt39
  let rt43 := rt41
  let rt47 := rt45
  let rt48 := rt47
  let rt50 := rt48
  let rt55 := rt54
  let rt57 := rt55
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_getreply_L387_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt11 rt13 rt15 rt16 rt18 rt21 rt23 rt25 rt26 rt28 rt32 rt33 rt37 rt39 rt41 rt43 rt45 rt47 rt48 rt50 rt54 rt55 rt57 k_7 k_9 k_10 arg0 a2 a4 m6 .null g8 res10 call12 a17 g20 call22 g24 m29 .null res31 m34 .null call36 call38 res40 g42 call44 res46 m51 .null call53 a56
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_40 hp_41 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_43) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_48 hp_49 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_51)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_9 : Val) (k_10 : Val) (k_11 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_login_L696_code k_9 k_10 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "ehlo_or_helo_if_needed" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 k_9 k_10 k_11 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_login_L696_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_9 k_10 k_11 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (rt20 : Rt) (k_1 : Val) (arg2 : Val) (arg0 : Val) (m4 : Val) (g6 : Val) (arg1 : Val) (call8 : Val) (call14 : Val) (m17 : Val) (call19 : Val) (cv10 : String) (cv12 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_mail_L534_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "putcmd" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "quoteaddr" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtStr ext (call8) (rt9) (rt11) (.str cv10)) →
    (ConcreteExtStr ext (.str "") (rt11) (rt13) (.str cv12)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "mail", .str (String.join (([Val.str "from:", Val.str cv10, Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteMethodRead (rt15) (arg0) "getreply" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt9 rt11 rt13 rt15 rt20 k_1 arg2 arg0 m4 g6 arg1 call8 call14 m17 call19 cv10 cv12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 hgm_5 hlg_6 hcall_0 hp_10 hst_11 hst_12 hcall_1 hp_16 hgm_17 hcall_2 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt3
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_mail_L534_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt13 rt15 rt16 rt20 k_1 arg2 arg0 m4 .null g6 arg1 call8 call14 m17 .null call19 cv10 cv12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_11) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt15 : Rt) (rt17 : Rt) (arg2 : Val) (arg1 : Val) (arg0 : Val) (m8 : Val) (fmt10 : Val) (g12 : Val) (fmt14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_putcmd_L374_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg2) (.str "") (.bool true)) →
    (3 < f.fast.size) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "\r") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "\n") false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "send" (m8)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (fmt10)) →
    (ConcreteGlobalRead (rt11) f "CRLF" (g12)) →
    (∀ sv, (g12 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (g12) (.null) (rt11) (rt15) (fmt14)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str (String.join (([fmt10, fmt14] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt11 rt15 rt17 arg2 arg1 arg0 m8 fmt10 g12 fmt14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hp_4 hct_5 hct_6 hgm_7 hp_8 hfm_9 hlg_10 hp_11 hfm_12 hcall_0 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_putcmd_L374_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt11 rt13 rt15 rt17 arg2 arg1 arg0 m8 .null fmt10 g12 fmt14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) hp_4 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt22 : Rt) (rt29 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (g9 : Val) (arg1 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (a24 : Val) (m26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_send_L355_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debuglevel" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sock" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, g11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteGlobalRead (rt14) f "sys" (g17)) →
    (ConcreteAttrRead2 (rt14) (g17) "audit" (a20)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [.str "smtplib.send", arg0, arg1])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrRead2 (rt22) (arg0) "sock" (a24)) →
    (ConcreteMethodRead (rt22) (a24) "sendall" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [arg1])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt14 rt22 rt29 arg0 a2 a6 g9 arg1 g11 call13 g17 a20 call21 a24 m26 call28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hga_4 htr_5 hlg_6 hlg_7 hcall_0 hp_11 htr_12 hlg_13 hga_14 hcall_1 hp_18 hga_19 hgm_20 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt23 := rt22
  let rt25 := rt23
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_send_L355_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt23 rt25 rt29 arg0 a2 a6 g9 arg1 g11 call13 g17 a20 call21 a24 m26 .null call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_sendmail_L809_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "ehlo_or_helo_if_needed" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_sendmail_L809_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_starttls_L764_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "ehlo_or_helo_if_needed" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 k_5 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_SMTP_starttls_L764_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py__addr_only_L157_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "email" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py__addr_only_L157_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_quoteaddr_L144_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "email" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bd.w22bd_Lib_smtplib_py_quoteaddr_L144_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_LMTP___init___L1068_code k_1)) →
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
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt4 k_1 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_LMTP___init___L1068_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt17 : Rt) (k_2 : Val) (cf2 : Val) (arg1 : Val) (res3 : Val) (g7 : Val) (dv9 : Val) (arg0 : Val) (sup11 : Val) (sa13 : Val) (arg2 : Val) (arg3 : Val) (callkw16 : Val) (kw15 : List String) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_LMTP_connect_L1074_code k_2)) →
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
    (6 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res3)) →
    (ConcreteCompare 119 (res3) (.str "/") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g7)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g7) ((if (5 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else [])) ([]) (rt10) (rt12) (sup11)) →
    (ConcreteAttrRead2 (rt12) (sup11) "connect" (sa13)) →
    (kwNames (k_2) (rt12) = .ok kw15 (rt12)) →
    (ConcreteExtCall2 ext (sa13) ((withSelf (.null) [arg1, arg2, arg3])) (kw15) (rt12) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (callkw16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt10 rt12 rt17 k_2 cf2 arg1 res3 g7 dv9 arg0 sup11 sa13 arg2 arg3 callkw16 kw15 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hbo_7 hcm_8 hlg_9 hp_10 hp_11 hcall_0 hga_13 hp_14 hcall_1 hp_18
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_LMTP_connect_L1074_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt5 rt8 rt10 rt12 rt14 rt17 k_2 cf2 arg1 res3 g7 dv9 arg0 sup11 sa13 arg2 arg3 callkw16 kw15 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 hp_11 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt12 : Rt) (rt16 : Rt) (rt26 : Rt) (k_2 : Val) (cf2 : Val) (arg0 : Val) (a4 : Val) (g7 : Val) (dv9 : Val) (sup11 : Val) (sa13 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call15 : Val) (a18 : Val) (m20 : Val) (a23 : Val) (callkw25 : Val) (kw24 : List String) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_SMTP_SSL__get_socket_L1037_code k_2)) →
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
    (5 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debuglevel" (a4)) →
    (ConcreteCompare 148 (a4) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g7)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g7) ((if (13 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else [])) ([]) (rt10) (rt12) (sup11)) →
    (ConcreteAttrRead2 (rt12) (sup11) "_get_socket" (sa13)) →
    (ConcreteExtCall2 ext (sa13) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt16) (arg0) "context" (a18)) →
    (ConcreteMethodRead (rt16) (a18) "wrap_socket" (m20)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_host" (a23)) →
    (kwNames (k_2) (rt16) = .ok kw24 (rt16)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [call15, a23])) (kw24) (rt16) (rt26) (callkw25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (callkw25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt10 rt12 rt16 rt26 k_2 cf2 arg0 a4 g7 dv9 sup11 sa13 arg1 arg2 arg3 call15 a18 m20 a23 callkw25 kw24 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hga_7 hcm_8 hlg_9 hp_10 hp_11 hcall_0 hga_13 hcall_1 hp_17 hp_18 hga_19 hgm_20 hga_21 hp_22 hcall_2 hp_26 hp_27
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt8 := rt5
  let rt14 := rt12
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  have hw := (PyLean.Bytecode.Wave22be.w22be_Lib_smtplib_py_SMTP_SSL__get_socket_L1037_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt22 rt26 k_2 cf2 arg0 a4 g7 dv9 sup11 sa13 arg1 arg2 arg3 call15 a18 m20 .null a23 callkw25 kw24 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 hp_11 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) hp_22 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 hp_27

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard171_bridge_count : Nat := 75
def shard171_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard171_bridge_thm : shard171_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-171"
    pyFile := "Lib/runpy.py"
    pyFns := ["libBridgesExt_shard_171"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (42 ok, 33 err; 36 pure, 39 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt171.lean"
    status := .proven
    prop := ``shard171_bridge_spec
    thm := some ``shard171_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt171
