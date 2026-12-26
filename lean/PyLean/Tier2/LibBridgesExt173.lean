import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22bg
import PyLean.Bytecode.Wave22bh
import PyLean.Bytecode.Wave22bi

/-!
PyLean.Tier2.LibBridgesExt173 — Auto-generated ConcreteBridgeExt2 Shards (Shard 173, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt173

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (k_7 : Val) (arg0 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_run_L627_code k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg0 : Val) = Val.none) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 46 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 k_6 k_7 arg0 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htre_3
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_subprocess_py_run_L627_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 k_7 arg0 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_3)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt5 : Rt) (rt11 : Rt) (rt13 : Rt) (rt19 : Rt) (rt27 : Rt) (rt29 : Rt) (rt33 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (mod2 : Val) (dv4 : Val) (a7 : Val) (a9 : Val) (fmt10 : Val) (dv12 : Val) (a15 : Val) (a17 : Val) (fmt18 : Val) (m21 : Val) (g23 : Val) (callkw26 : Val) (dv28 : Val) (a31 : Val) (dv32 : Val) (a35 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_Class_get_methods_L246_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) (rt1) (rt3) (mod2)) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv4 rt5) →
    ((dv4 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt5) (dv4) "__class__" (a7)) →
    (ConcreteAttrRead2 (rt5) (a7) "__module__" (a9)) →
    (∀ sv, (a9 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a9) (.null) (rt5) (rt11) (fmt10)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt13) (dv12) "__class__" (a15)) →
    (ConcreteAttrRead2 (rt13) (a15) "__name__" (a17)) →
    (∀ sv, (a17 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a17) (.null) (rt13) (rt19) (fmt18)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt19) (mod2) "warn" (m21)) →
    (ConcreteGlobalRead (rt19) f "DeprecationWarning" (g23)) →
    (kwNames (k_3) (rt19) = .ok kw25 (rt19)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str (String.join (([Val.str (String.join (([fmt10, Val.str ".", fmt18] : List Val).map fun | Val.str sv => sv | _ => "")), Val.str ".get_methods() is deprecated and will be removed in Python 3.16."] : List Val).map fun | Val.str sv => sv | _ => "")), g23, Val.int 2])) (kw25) (rt19) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt27) = .ok dv28 rt29) →
    ((dv28 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt29) (dv28) "_Class__methods" (a31)) →
    ((a31 : Val) ≠ Val.none) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt29) = .ok dv32 rt33) →
    ((dv32 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt33) (dv32) "_Class__methods" (a35)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (a35) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt1 rt3 rt5 rt11 rt13 rt19 rt27 rt29 rt33 k_3 k_4 arg0 mod2 dv4 a7 a9 fmt10 dv12 a15 a17 fmt18 m21 g23 callkw26 dv28 a31 dv32 a35 kw25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hp_4 hp_5 hp_6 hga_7 hga_8 hp_9 hfm_10 hp_11 hp_12 hga_13 hga_14 hp_15 hfm_16 hp_17 hgm_18 hlg_19 hp_20 hcall_0 hp_24 hp_25 hp_26 hga_27 hp_28 hp_29 hp_30 hga_31
  let rt6 := rt5
  let rt8 := rt6
  let rt14 := rt13
  let rt16 := rt14
  let rt20 := rt19
  let rt24 := rt20
  let rt30 := rt29
  let rt34 := rt33
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_Class_get_methods_L246_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt11 rt13 rt14 rt16 rt19 rt20 rt24 rt27 rt29 rt30 rt33 rt34 k_3 k_4 arg0 mod2 dv4 a7 a9 fmt10 dv12 a15 a17 fmt18 m21 .null g23 callkw26 dv28 a31 dv32 a35 kw25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_10) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_16) hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) hp_20 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_24 hp_25 hp_26 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) hp_28 hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (k_0 : Val) (arg0 : Val) (arg1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_Function___idents_matching_L189_code k_0)) →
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
    (ConcreteGlobalMiss (rt2) (rt4) f "tuple" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt1 rt2 rt4 k_0 arg0 arg1 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlge_6
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_Function___idents_matching_L189_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 k_0 arg0 arg1 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_6)

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (arg1 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g9 : Val) (arg2 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTableFactory_new_L33_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "type" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_symtable" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "TYPE_FUNCTION" (a6)) →
    (ConcreteCompare 88 (a2) (a6) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Function" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt12 arg1 a2 g3 a6 g9 arg2 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hga_4 hcm_5 hlg_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTableFactory_new_L33_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt10 rt12 arg1 a2 g3 a6 g9 arg2 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (mp3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable___init___L62_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_table" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_filename" (arg2)) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (ConcreteAttrWrite (rt4) (rt6) (arg0) "_symbols" (mp3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt1 rt2 rt4 rt6 arg1 arg0 arg2 mp3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hp_5 hsa_7
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable___init___L62_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt5 rt6 arg1 arg0 arg2 mp3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) hp_5 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a8 : Val) (a10 : Val) (m14 : Val) (a17 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable___repr___L67_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SymbolTable" (g3)) →
    (ConcreteCompare 88 (a2) (g3) (.bool true)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_table" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "name" (a10)) →
    (ConcreteCompare 88 (a10) (.str "top") (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "<{0}SymbolTable for module {1}>") "format" (m14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_filename" (a17)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "", a17])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt19 arg0 a2 g3 a8 a10 m14 a17 call18 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hcm_3 hp_4 hga_5 hga_6 hcm_7 hgm_8 hga_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := rt11
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable___repr___L67_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt11 rt13 rt16 rt19 arg0 a2 g3 a8 a10 m14 .null a17 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable_get_identifiers_L138_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_table" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "symbols" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "keys" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt9 arg0 a2 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable_get_identifiers_L138_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g11 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable_get_type_L80_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_table" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "type" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_symtable" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "TYPE_MODULE" (a8)) →
    (ConcreteCompare 88 (a4) (a8) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SymbolTableType" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "MODULE" (a14)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (a14) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt arg0 a2 a4 g5 a8 g11 a14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hlg_3 hga_4 hcm_5 hlg_6 hga_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable_get_type_L80_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 rt9 rt12 rt13 arg0 a2 a4 g5 a8 g11 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable_is_nested_L128_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_table" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "nested" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt8 g1 arg0 a4 a6 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_SymbolTable_is_nested_L128_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 g1 arg0 a4 a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (a18 : Val) (res19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_Symbol_get_namespace_L400_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__namespaces" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 88 (call5) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt6) f "len" (g9)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_Symbol__namespaces" (a12)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a12])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteCompare 148 (call13) (Val.int 1) (.bool false)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_Symbol__namespaces" (a18)) →
    (ConcreteBinOp2 (rt14) 26 (a18) (Val.int 0) (res19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (res19) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt14 g1 arg0 a4 call5 g9 a12 call13 a18 res19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7 hlg_8 hga_9 hcall_1 hp_13 hcm_14 hga_15 hbo_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt15 := rt14
  let rt17 := rt15
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_Symbol_get_namespace_L400_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt15 rt17 rt20 g1 arg0 a4 call5 g9 a12 call13 a18 res19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_1 : Val) (k_6 : Val) (arg6 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_main_L420_code k_1 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[6]? = some arg6) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg6)) } = rt1) →
    (6 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "sys" (.none) (Val.int 0) (rt1) (rt3) (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 5) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 5 } (ev2) (rt3))
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt1 rt3 k_1 k_6 arg6 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hime_3
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_main_L420_wp.1) P (concreteOMExt2 P ext) f rt rt1 rt3 k_1 k_6 arg6 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_3 fr))

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (callkw6 : Val) (g8 : Val) (call10 : Val) (kw5 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_symtable_L20_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_symtable" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "symtable" (a4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0, arg1, arg2, arg3])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_newSymbolTable" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [callkw6, arg1])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt7 rt11 k_1 g1 a4 arg0 arg1 arg2 arg3 callkw6 g8 call10 kw5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hp_6 hcall_0 hp_10 hp_11 hlg_12 hcall_1 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_symtable_py_symtable_L20_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 k_1 g1 a4 arg0 arg1 arg2 arg3 callkw6 g8 call10 kw5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_4 : Val) (mp1 : Val) (arg1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__expand_vars_L260_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss (rt2) (rt5) f "_extend_dict" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 10 } (ev4) (rt5))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 rt5 k_4 mp1 arg1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hp_4 hlge_5
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__expand_vars_L260_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_4 mp1 arg1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 hp_4 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_5)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__get_preferred_schemes_L278_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__get_preferred_schemes_L278_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt15 : Rt) (rt21 : Rt) (mod1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (g18 : Val) (call20 : Val) (a23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__get_sysconfigdata_L356_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "importlib" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "_get_sysconfigdata_name" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "os" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "environ" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "get" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "_PYTHON_SYSCONFIGDATA_PATH"])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt15) (call14) true) →
    (ConcreteGlobalRead (rt15) f "_import_from_directory" (g18)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [call14, call5])) ([]) (rt15) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt21) (call20) "build_time_vars" (a23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (a23) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt2 rt6 rt15 rt21 mod1 g3 call5 g7 a10 m12 call14 g18 call20 a23 h0 hc hip hst hown hrec hexc him_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hgm_10 hcall_1 hp_14 hp_15 htr_16 hlg_17 hcall_2 hp_21 hp_22 hga_23
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt17 := rt15
  let rt19 := rt17
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__get_sysconfigdata_L356_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt21 rt22 mod1 g3 call5 g7 a10 m12 .null call14 g18 call20 a23
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt17 : Rt) (rt30 : Rt) (rt47 : Rt) (rt50 : Rt) (rt55 : Rt) (rt60 : Rt) (rt65 : Rt) (rt68 : Rt) (rt71 : Rt) (rt74 : Rt) (rt77 : Rt) (rt82 : Rt) (rt89 : Rt) (rt93 : Rt) (rt96 : Rt) (rt100 : Rt) (rt105 : Rt) (rt108 : Rt) (rt111 : Rt) (rt120 : Rt) (rt123 : Rt) (rt140 : Rt) (rt145 : Rt) (rt154 : Rt) (rt164 : Rt) (rt167 : Rt) (rt174 : Rt) (mp1 : Val) (g5 : Val) (a8 : Val) (m10 : Val) (g12 : Val) (a15 : Val) (call16 : Val) (g18 : Val) (a21 : Val) (m23 : Val) (g25 : Val) (a28 : Val) (call29 : Val) (g31 : Val) (g33 : Val) (g35 : Val) (a38 : Val) (g39 : Val) (a42 : Val) (g45 : Val) (g48 : Val) (g51 : Val) (g53 : Val) (g56 : Val) (g58 : Val) (g61 : Val) (g63 : Val) (g66 : Val) (g69 : Val) (g72 : Val) (g75 : Val) (g78 : Val) (g80 : Val) (g83 : Val) (a86 : Val) (g87 : Val) (g90 : Val) (call92 : Val) (g94 : Val) (g97 : Val) (call99 : Val) (m102 : Val) (call104 : Val) (g106 : Val) (g109 : Val) (g112 : Val) (a115 : Val) (m117 : Val) (call119 : Val) (g121 : Val) (g124 : Val) (a127 : Val) (g130 : Val) (g134 : Val) (m137 : Val) (call139 : Val) (g143 : Val) (g146 : Val) (m149 : Val) (g151 : Val) (call153 : Val) (g155 : Val) (a158 : Val) (g161 : Val) (call163 : Val) (g165 : Val) (g168 : Val) (a171 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__init_config_vars_L508_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    ((dictSetStr f.globals "_CONFIG_VARS" (mp1) : RM Unit) (rt2) = .ok () rt4) →
    (ConcreteGlobalRead (rt4) f "os" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "path" (a8)) →
    (ConcreteMethodRead (rt4) (a8) "normpath" (m10)) →
    (ConcreteGlobalRead (rt4) f "sys" (g12)) →
    (ConcreteAttrRead2 (rt4) (g12) "prefix" (a15)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a15])) ([]) (rt4) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt17) f "os" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "path" (a21)) →
    (ConcreteMethodRead (rt17) (a21) "normpath" (m23)) →
    (ConcreteGlobalRead (rt17) f "sys" (g25)) →
    (ConcreteAttrRead2 (rt17) (g25) "exec_prefix" (a28)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [a28])) ([]) (rt17) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt30) f "_BASE_PREFIX" (g31)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt30) f "_BASE_EXEC_PREFIX" (g33)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt30) f "sys" (g35)) →
    (ConcreteAttrRead2 (rt30) (g35) "abiflags" (a38)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt30) f "os" (g39)) →
    (ConcreteAttrRead2 (rt30) (g39) "name" (a42)) →
    (ConcreteCompare 88 (a42) (.str "posix") (.bool false)) →
    (ConcreteGlobalRead (rt30) f "_CONFIG_VARS" (g45)) →
    (ConcreteSetItem (rt30) (rt47) (g45) (.str "prefix") (call16)) →
    (ConcreteGlobalRead (rt47) f "_CONFIG_VARS" (g48)) →
    (ConcreteSetItem (rt47) (rt50) (g48) (.str "exec_prefix") (call29)) →
    (ConcreteGlobalRead (rt50) f "_PY_VERSION" (g51)) →
    (ConcreteGlobalRead (rt50) f "_CONFIG_VARS" (g53)) →
    (ConcreteSetItem (rt50) (rt55) (g53) (.str "py_version") (g51)) →
    (ConcreteGlobalRead (rt55) f "_PY_VERSION_SHORT" (g56)) →
    (ConcreteGlobalRead (rt55) f "_CONFIG_VARS" (g58)) →
    (ConcreteSetItem (rt55) (rt60) (g58) (.str "py_version_short") (g56)) →
    (ConcreteGlobalRead (rt60) f "_PY_VERSION_SHORT_NO_DOT" (g61)) →
    (ConcreteGlobalRead (rt60) f "_CONFIG_VARS" (g63)) →
    (ConcreteSetItem (rt60) (rt65) (g63) (.str "py_version_nodot") (g61)) →
    (ConcreteGlobalRead (rt65) f "_CONFIG_VARS" (g66)) →
    (ConcreteSetItem (rt65) (rt68) (g66) (.str "installed_base") (g31)) →
    (ConcreteGlobalRead (rt68) f "_CONFIG_VARS" (g69)) →
    (ConcreteSetItem (rt68) (rt71) (g69) (.str "base") (call16)) →
    (ConcreteGlobalRead (rt71) f "_CONFIG_VARS" (g72)) →
    (ConcreteSetItem (rt71) (rt74) (g72) (.str "installed_platbase") (g33)) →
    (ConcreteGlobalRead (rt74) f "_CONFIG_VARS" (g75)) →
    (ConcreteSetItem (rt74) (rt77) (g75) (.str "platbase") (call29)) →
    (ConcreteGlobalRead (rt77) f "_PROJECT_BASE" (g78)) →
    (ConcreteGlobalRead (rt77) f "_CONFIG_VARS" (g80)) →
    (ConcreteSetItem (rt77) (rt82) (g80) (.str "projectbase") (g78)) →
    (ConcreteGlobalRead (rt82) f "sys" (g83)) →
    (ConcreteAttrRead2 (rt82) (g83) "platlibdir" (a86)) →
    (ConcreteGlobalRead (rt82) f "_CONFIG_VARS" (g87)) →
    (ConcreteSetItem (rt82) (rt89) (g87) (.str "platlibdir") (a86)) →
    (ConcreteGlobalRead (rt89) f "_get_implementation" (g90)) →
    (ConcreteExtCall2 ext (g90) ((withSelf (.null) [])) ([]) (rt89) (rt93) (call92)) →
    (rt93.pendingExc = .null) →
    (ConcreteGlobalRead (rt93) f "_CONFIG_VARS" (g94)) →
    (ConcreteSetItem (rt93) (rt96) (g94) (.str "implementation") (call92)) →
    (ConcreteGlobalRead (rt96) f "_get_implementation" (g97)) →
    (ConcreteExtCall2 ext (g97) ((withSelf (.null) [])) ([]) (rt96) (rt100) (call99)) →
    (rt100.pendingExc = .null) →
    (ConcreteMethodRead (rt100) (call99) "lower" (m102)) →
    (ConcreteExtCall2 ext (m102) ((withSelf (.null) [])) ([]) (rt100) (rt105) (call104)) →
    (rt105.pendingExc = .null) →
    (ConcreteGlobalRead (rt105) f "_CONFIG_VARS" (g106)) →
    (ConcreteSetItem (rt105) (rt108) (g106) (.str "implementation_lower") (call104)) →
    (ConcreteGlobalRead (rt108) f "_CONFIG_VARS" (g109)) →
    (ConcreteSetItem (rt108) (rt111) (g109) (.str "abiflags") (a38)) →
    (ConcreteGlobalRead (rt111) f "sys" (g112)) →
    (ConcreteAttrRead2 (rt111) (g112) "winver" (a115)) →
    (ConcreteMethodRead (rt111) (a115) "replace" (m117)) →
    (ConcreteExtCall2 ext (m117) ((withSelf (.null) [.str ".", .str ""])) ([]) (rt111) (rt120) (call119)) →
    (rt120.pendingExc = .null) →
    (ConcreteGlobalRead (rt120) f "_CONFIG_VARS" (g121)) →
    (ConcreteSetItem (rt120) (rt123) (g121) (.str "py_version_nodot_plat") (call119)) →
    (ConcreteGlobalRead (rt123) f "os" (g124)) →
    (ConcreteAttrRead2 (rt123) (g124) "name" (a127)) →
    (ConcreteCompare 88 (a127) (.str "nt") (.bool false)) →
    (ConcreteGlobalRead (rt123) f "_HAS_USER_BASE" (g130)) →
    (ConcreteTruthy (rt123) (g130) false) →
    (ConcreteGlobalRead (rt123) f "_CONFIG_VARS" (g134)) →
    (ConcreteMethodRead (rt123) (g134) "get" (m137)) →
    (ConcreteExtCall2 ext (m137) ((withSelf (.null) [.str "Py_GIL_DISABLED"])) ([]) (rt123) (rt140) (call139)) →
    (rt140.pendingExc = .null) →
    (ConcreteTruthy (rt140) (call139) false) →
    (ConcreteGlobalRead (rt140) f "_CONFIG_VARS" (g143)) →
    (ConcreteSetItem (rt140) (rt145) (g143) (.str "abi_thread") (.str "")) →
    (ConcreteGlobalRead (rt145) f "_CONFIG_VARS" (g146)) →
    (ConcreteMethodRead (rt145) (g146) "get" (m149)) →
    (ConcreteGlobalRead (rt145) f "_PROJECT_BASE" (g151)) →
    (ConcreteExtCall2 ext (m149) ((withSelf (.null) [.str "srcdir", g151])) ([]) (rt145) (rt154) (call153)) →
    (rt154.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt154) f "os" (g155)) →
    (ConcreteAttrRead2 (rt154) (g155) "name" (a158)) →
    (ConcreteCompare 88 (a158) (.str "posix") (.bool false)) →
    (ConcreteGlobalRead (rt154) f "_safe_realpath" (g161)) →
    (ConcreteExtCall2 ext (g161) ((withSelf (.null) [call153])) ([]) (rt154) (rt164) (call163)) →
    (rt164.pendingExc = .null) →
    (ConcreteGlobalRead (rt164) f "_CONFIG_VARS" (g165)) →
    (ConcreteSetItem (rt164) (rt167) (g165) (.str "srcdir") (call163)) →
    (ConcreteGlobalRead (rt167) f "sys" (g168)) →
    (ConcreteAttrRead2 (rt167) (g168) "platform" (a171)) →
    (ConcreteCompare 88 (a171) (.str "darwin") (.bool false)) →
    ((dictSetStr f.globals "_CONFIG_VARS_INITIALIZED" (.bool true) : RM Unit) (rt167) = .ok () rt174) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 146) f none rt = .ok (.none) { rt174 with pyRecursionRemaining := (rt174).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt2 rt4 rt17 rt30 rt47 rt50 rt55 rt60 rt65 rt68 rt71 rt74 rt77 rt82 rt89 rt93 rt96 rt100 rt105 rt108 rt111 rt120 rt123 rt140 rt145 rt154 rt164 rt167 rt174 mp1 g5 a8 m10 g12 a15 call16 g18 a21 m23 g25 a28 call29 g31 g33 g35 a38 g39 a42 g45 g48 g51 g53 g56 g58 g61 g63 g66 g69 g72 g75 g78 g80 g83 a86 g87 g90 call92 g94 g97 call99 m102 call104 g106 g109 g112 a115 m117 call119 g121 g124 a127 g130 g134 m137 call139 g143 g146 m149 g151 call153 g155 a158 g161 call163 g165 g168 a171 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlg_3 hga_4 hgm_5 hlg_6 hga_7 hcall_0 hp_11 hp_12 hlg_13 hga_14 hgm_15 hlg_16 hga_17 hcall_1 hp_21 hp_22 hlg_23 hp_24 hlg_25 hp_26 hlg_27 hga_28 hp_29 hlg_30 hga_31 hcm_32 hlg_33 hsi_34 hlg_35 hsi_36 hlg_37 hlg_38 hsi_39 hlg_40 hlg_41 hsi_42 hlg_43 hlg_44 hsi_45 hlg_46 hsi_47 hlg_48 hsi_49 hlg_50 hsi_51 hlg_52 hsi_53 hlg_54 hlg_55 hsi_56 hlg_57 hga_58 hlg_59 hsi_60 hlg_61 hcall_2 hp_65 hlg_66 hsi_67 hlg_68 hcall_3 hp_72 hgm_73 hcall_4 hp_77 hlg_78 hsi_79 hlg_80 hsi_81 hlg_82 hga_83 hgm_84 hcall_5 hp_88 hlg_89 hsi_90 hlg_91 hga_92 hcm_93 hlg_94 htr_95 hlg_96 hgm_97 hcall_6 hp_101 htr_102 hlg_103 hsi_104 hlg_105 hgm_106 hlg_107 hcall_7 hp_111 hp_112 hlg_113 hga_114 hcm_115 hlg_116 hcall_8 hp_120 hlg_121 hsi_122 hlg_123 hga_124 hcm_125 hp_126
  let rt3 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt9
  let rt14 := rt13
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  let rt26 := rt22
  let rt27 := rt26
  let rt32 := rt30
  let rt34 := rt32
  let rt36 := rt34
  let rt37 := rt36
  let rt40 := rt37
  let rt41 := rt40
  let rt43 := rt41
  let rt46 := rt43
  let rt49 := rt47
  let rt52 := rt50
  let rt54 := rt52
  let rt57 := rt55
  let rt59 := rt57
  let rt62 := rt60
  let rt64 := rt62
  let rt67 := rt65
  let rt70 := rt68
  let rt73 := rt71
  let rt76 := rt74
  let rt79 := rt77
  let rt81 := rt79
  let rt84 := rt82
  let rt85 := rt84
  let rt88 := rt85
  let rt91 := rt89
  let rt95 := rt93
  let rt98 := rt96
  let rt101 := rt100
  let rt107 := rt105
  let rt110 := rt108
  let rt113 := rt111
  let rt114 := rt113
  let rt116 := rt114
  let rt122 := rt120
  let rt125 := rt123
  let rt126 := rt125
  let rt128 := rt126
  let rt131 := rt128
  let rt133 := rt131
  let rt135 := rt133
  let rt136 := rt135
  let rt142 := rt140
  let rt144 := rt142
  let rt147 := rt145
  let rt148 := rt147
  let rt152 := rt148
  let rt156 := rt154
  let rt157 := rt156
  let rt159 := rt157
  let rt162 := rt159
  let rt166 := rt164
  let rt169 := rt167
  let rt170 := rt169
  let rt172 := rt170
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__init_config_vars_L508_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt6 rt7 rt9 rt13 rt14 rt17 rt19 rt20 rt22 rt26 rt27 rt30 rt32 rt34 rt36 rt37 rt40 rt41 rt43 rt46 rt47 rt49 rt50 rt52 rt54 rt55 rt57 rt59 rt60 rt62 rt64 rt65 rt67 rt68 rt70 rt71 rt73 rt74 rt76 rt77 rt79 rt81 rt82 rt84 rt85 rt88 rt89 rt91 rt93 rt95 rt96 rt98 rt100 rt101 rt105 rt107 rt108 rt110 rt111 rt113 rt114 rt116 rt120 rt122 rt123 rt125 rt126 rt128 rt131 rt133 rt135 rt136 rt140 rt142 rt144 rt145 rt147 rt148 rt152 rt154 rt156 rt157 rt159 rt162 rt164 rt166 rt167 rt169 rt170 rt172 rt174 mp1 g5 a8 m10 .null g12 a15 call16 g18 a21 m23 .null g25 a28 call29 g31 g33 g35 a38 g39 a42 g45 g48 g51 g53 g56 g58 g61 g63 g66 g69 g72 g75 g78 g80 g83 a86 g87 g90 call92 g94 g97 call99 m102 .null call104 g106 g109 g112 a115 m117 .null call119 g121 g124 a127 g130 g134 m137 .null call139 g143 g146 m149 .null g151 call153 g155 a158 g161 call163 g165 g168 a171
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_34) (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_47) (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_49) (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_51) (concrete_loadGlobal_of_read _ _ _ _ hlg_52) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_53) (concrete_loadGlobal_of_read _ _ _ _ hlg_54) (concrete_loadGlobal_of_read _ _ _ _ hlg_55) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_56) (concrete_loadGlobal_of_read _ _ _ _ hlg_57) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_58) (concrete_loadGlobal_of_read _ _ _ _ hlg_59) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_65 (concrete_loadGlobal_of_read _ _ _ _ hlg_66) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_67) (concrete_loadGlobal_of_read _ _ _ _ hlg_68) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_72 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_73) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_77 (concrete_loadGlobal_of_read _ _ _ _ hlg_78) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_79) (concrete_loadGlobal_of_read _ _ _ _ hlg_80) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_81) (concrete_loadGlobal_of_read _ _ _ _ hlg_82) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_83) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_84) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_88 (concrete_loadGlobal_of_read _ _ _ _ hlg_89) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_90) (concrete_loadGlobal_of_read _ _ _ _ hlg_91) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_92) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_93) (concrete_loadGlobal_of_read _ _ _ _ hlg_94) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_95) (concrete_loadGlobal_of_read _ _ _ _ hlg_96) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_97) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_101 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_102) (concrete_loadGlobal_of_read _ _ _ _ hlg_103) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_104) (concrete_loadGlobal_of_read _ _ _ _ hlg_105) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_106) (concrete_loadGlobal_of_read _ _ _ _ hlg_107) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_111 hp_112 (concrete_loadGlobal_of_read _ _ _ _ hlg_113) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_114) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_115) (concrete_loadGlobal_of_read _ _ _ _ hlg_116) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_120 (concrete_loadGlobal_of_read _ _ _ _ hlg_121) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_122) (concrete_loadGlobal_of_read _ _ _ _ hlg_123) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_124) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_125) hp_126

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (rt9 : Rt) (rt13 : Rt) (rt14 : Rt) (rt18 : Rt) (rt19 : Rt) (rt27 : Rt) (rt29 : Rt) (rt42 : Rt) (rt43 : Rt) (rt56 : Rt) (rt58 : Rt) (rt60 : Rt) (rt61 : Rt) (rt67 : Rt) (rt70 : Rt) (rt73 : Rt) (rt88 : Rt) (rt90 : Rt) (rt91 : Rt) (rt102 : Rt) (rt111 : Rt) (rt114 : Rt) (mod1 : Val) (mod3 : Val) (g5 : Val) (call7 : Val) (arg0 : Val) (g10 : Val) (call12 : Val) (g15 : Val) (call17 : Val) (m21 : Val) (m24 : Val) (call26 : Val) (call28 : Val) (m31 : Val) (res33 : Val) (res37 : Val) (call41 : Val) (g44 : Val) (g46 : Val) (a49 : Val) (m51 : Val) (g53 : Val) (call55 : Val) (call57 : Val) (call59 : Val) (g62 : Val) (g64 : Val) (call66 : Val) (g71 : Val) (g74 : Val) (a77 : Val) (m79 : Val) (g81 : Val) (g83 : Val) (a86 : Val) (call87 : Val) (call89 : Val) (g92 : Val) (a95 : Val) (m97 : Val) (res99 : Val) (call101 : Val) (g103 : Val) (a106 : Val) (m108 : Val) (call110 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__init_non_posix_L384_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "_winapi" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "_sysconfig" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "get_path" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [.str "stdlib"])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteSetItem (rt8) (rt9) (arg0) (.str "LIBDEST") (call7)) →
    (ConcreteGlobalRead (rt9) f "get_path" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [.str "platstdlib"])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteSetItem (rt13) (rt14) (arg0) (.str "BINLIBDEST") (call12)) →
    (ConcreteGlobalRead (rt14) f "get_path" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [.str "include"])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteSetItem (rt18) (rt19) (arg0) (.str "INCLUDEPY") (call17)) →
    (ConcreteMethodRead (rt19) (arg0) "update" (m21)) →
    (ConcreteMethodRead (rt19) (mod3) "config_vars" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [])) ([]) (rt19) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [call26])) ([]) (rt27) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (.str "") "join" (m31)) →
    (ConcreteBinOp2 (rt29) 26 (arg0) (.str "Py_GIL_DISABLED") (res33)) →
    (ConcreteTruthy (rt29) (res33) false) →
    (ConcreteBinOp2 (rt29) 26 (arg0) (.str "Py_DEBUG") (res37)) →
    (ConcreteTruthy (rt29) (res37) false) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [.ref (rt29).heap.size])) ([]) ({ rt29 with heap := (rt29).heap.push (.tuple ([.str "", .str ""] : List Val).toArray) }) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteSetItem (rt42) (rt43) (arg0) (.str "ABIFLAGS") (call41)) →
    (ConcreteGlobalRead (rt43) f "_safe_realpath" (g44)) →
    (ConcreteGlobalRead (rt43) f "os" (g46)) →
    (ConcreteAttrRead2 (rt43) (g46) "path" (a49)) →
    (ConcreteMethodRead (rt43) (a49) "join" (m51)) →
    (ConcreteGlobalRead (rt43) f "get_config_var" (g53)) →
    (ConcreteExtCall2 ext (g53) ((withSelf (.null) [.str "installed_base"])) ([]) (rt43) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [call55, .str "libs"])) ([]) (rt56) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteExtCall2 ext (g44) ((withSelf (.null) [call57])) ([]) (rt58) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (ConcreteSetItem (rt60) (rt61) (arg0) (.str "LIBDIR") (call59)) →
    (ConcreteGlobalRead (rt61) f "hasattr" (g62)) →
    (ConcreteGlobalRead (rt61) f "sys" (g64)) →
    (ConcreteExtCall2 ext (g62) ((withSelf (.null) [g64, .str "dllhandle"])) ([]) (rt61) (rt67) (call66)) →
    (rt67.pendingExc = .null) →
    (ConcreteTruthy (rt67) (call66) false) →
    (ConcreteSetItem (rt67) (rt70) (arg0) (.str "EXE") (.str ".exe")) →
    (ConcreteGlobalRead (rt70) f "_PY_VERSION_SHORT_NO_DOT" (g71)) →
    (ConcreteSetItem (rt70) (rt73) (arg0) (.str "VERSION") (g71)) →
    (ConcreteGlobalRead (rt73) f "os" (g74)) →
    (ConcreteAttrRead2 (rt73) (g74) "path" (a77)) →
    (ConcreteMethodRead (rt73) (a77) "dirname" (m79)) →
    (ConcreteGlobalRead (rt73) f "_safe_realpath" (g81)) →
    (ConcreteGlobalRead (rt73) f "sys" (g83)) →
    (ConcreteAttrRead2 (rt73) (g83) "executable" (a86)) →
    (ConcreteExtCall2 ext (g81) ((withSelf (.null) [a86])) ([]) (rt73) (rt88) (call87)) →
    (rt88.pendingExc = .null) →
    (ConcreteExtCall2 ext (m79) ((withSelf (.null) [call87])) ([]) (rt88) (rt90) (call89)) →
    (rt90.pendingExc = .null) →
    (ConcreteSetItem (rt90) (rt91) (arg0) (.str "BINDIR") (call89)) →
    (ConcreteGlobalRead (rt91) f "os" (g92)) →
    (ConcreteAttrRead2 (rt91) (g92) "path" (a95)) →
    (ConcreteMethodRead (rt91) (a95) "join" (m97)) →
    (ConcreteBinOp2 (rt91) 26 (arg0) (.str "prefix") (res99)) →
    (ConcreteExtCall2 ext (m97) ((withSelf (.null) [res99, .str "share", .str "zoneinfo"])) ([]) (rt91) (rt102) (call101)) →
    (rt102.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt102) f "os" (g103)) →
    (ConcreteAttrRead2 (rt102) (g103) "path" (a106)) →
    (ConcreteMethodRead (rt102) (a106) "exists" (m108)) →
    (ConcreteExtCall2 ext (m108) ((withSelf (.null) [call101])) ([]) (rt102) (rt111) (call110)) →
    (rt111.pendingExc = .null) →
    (ConcreteTruthy (rt111) (call110) true) →
    (ConcreteSetItem (rt111) (rt114) (arg0) (.str "TZPATH") (call101)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 114) f none rt = .ok (.none) { rt114 with pyRecursionRemaining := (rt114).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt2 rt4 rt8 rt9 rt13 rt14 rt18 rt19 rt27 rt29 rt42 rt43 rt56 rt58 rt60 rt61 rt67 rt70 rt73 rt88 rt90 rt91 rt102 rt111 rt114 mod1 mod3 g5 call7 arg0 g10 call12 g15 call17 m21 m24 call26 call28 m31 res33 res37 call41 g44 g46 a49 m51 g53 call55 call57 call59 g62 g64 call66 g71 g74 a77 m79 g81 g83 a86 call87 call89 g92 a95 m97 res99 call101 g103 a106 m108 call110 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 him_3 hp_4 hlg_5 hcall_0 hp_9 hsi_10 hlg_11 hcall_1 hp_15 hsi_16 hlg_17 hcall_2 hp_21 hsi_22 hgm_23 hgm_24 hcall_3 hp_28 hcall_4 hp_32 hgm_33 hbo_34 htr_35 hbo_36 htr_37 hcall_5 hp_41 hsi_42 hlg_43 hlg_44 hga_45 hgm_46 hlg_47 hcall_6 hp_51 hcall_7 hp_55 hcall_8 hp_59 hsi_60 hlg_61 hlg_62 hcall_9 hp_66 htr_67 hsi_68 hlg_69 hsi_70 hlg_71 hga_72 hgm_73 hlg_74 hlg_75 hga_76 hcall_10 hp_80 hcall_11 hp_84 hsi_85 hlg_86 hga_87 hgm_88 hbo_89 hcall_12 hp_93 hp_94 hlg_95 hga_96 hgm_97 hcall_13 hp_101 htr_102 hsi_103
  let rt6 := rt4
  let rt11 := rt9
  let rt16 := rt14
  let rt20 := rt19
  let rt23 := rt20
  let rt30 := rt29
  let rt34 := rt30
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt45 := rt43
  let rt47 := rt45
  let rt48 := rt47
  let rt50 := rt48
  let rt54 := rt50
  let rt63 := rt61
  let rt65 := rt63
  let rt69 := rt67
  let rt72 := rt70
  let rt75 := rt73
  let rt76 := rt75
  let rt78 := rt76
  let rt82 := rt78
  let rt84 := rt82
  let rt85 := rt84
  let rt93 := rt91
  let rt94 := rt93
  let rt96 := rt94
  let rt100 := rt96
  let rt104 := rt102
  let rt105 := rt104
  let rt107 := rt105
  let rt113 := rt111
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__init_non_posix_L384_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 rt14 rt16 rt18 rt19 rt20 rt23 rt27 rt29 rt30 rt34 rt36 rt38 rt40 rt42 rt43 rt45 rt47 rt48 rt50 rt54 rt56 rt58 rt60 rt61 rt63 rt65 rt67 rt69 rt70 rt72 rt73 rt75 rt76 rt78 rt82 rt84 rt85 rt88 rt90 rt91 rt93 rt94 rt96 rt100 rt102 rt104 rt105 rt107 rt111 rt113 rt114 mod1 mod3 g5 call7 arg0 g10 call12 g15 call17 m21 .null m24 .null call26 call28 m31 .null res33 res37 call41 g44 g46 a49 m51 .null g53 call55 call57 call59 g62 g64 call66 g71 g74 a77 m79 .null g81 g83 a86 call87 call89 g92 a95 m97 .null res99 call101 g103 a106 m108 .null call110
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_35) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_36) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_51 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_55 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_59 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_66 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_67) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_68) (concrete_loadGlobal_of_read _ _ _ _ hlg_69) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_70) (concrete_loadGlobal_of_read _ _ _ _ hlg_71) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_72) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_73) (concrete_loadGlobal_of_read _ _ _ _ hlg_74) (concrete_loadGlobal_of_read _ _ _ _ hlg_75) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_76) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_80 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_84 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_85) (concrete_loadGlobal_of_read _ _ _ _ hlg_86) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_87) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_88) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_89) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_93 hp_94 (concrete_loadGlobal_of_read _ _ _ _ hlg_95) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_96) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_97) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_101 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_102) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_103)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt18 : Rt) (g1 : Val) (a4 : Val) (g7 : Val) (call9 : Val) (res11 : Val) (g13 : Val) (g15 : Val) (call17 : Val) (cmp20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__installation_is_relocated_L366_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "name" (a4)) →
    (ConcreteCompare 119 (a4) (.str "posix") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_sysconfigdata" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteBinOp2 (rt10) 26 (call9) (.str "prefix") (res11)) →
    (ConcreteGlobalRead (rt10) f "getattr" (g13)) →
    (ConcreteGlobalRead (rt10) f "sys" (g15)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [g15, .str "base_prefix", .str ""])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteCompare 103 (res11) (call17) (cmp20)) →
    (ConcreteTruthy (rt18) (cmp20) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (cmp20) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt10 rt18 g1 a4 g7 call9 res11 g13 g15 call17 cmp20 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hcm_2 hlg_3 hcall_0 hp_7 hp_8 hbo_9 hlg_10 hlg_11 hcall_1 hp_15 hcm_16 htr_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt19 := rt18
  let rt22 := rt19
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py__installation_is_relocated_L366_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 g1 a4 g7 call9 res11 g13 g15 call17 cmp20
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py_expand_makefile_vars_L762_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py_expand_makefile_vars_L762_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_21 : Val) (k_26 : Val) (k_31 : Val) (k_33 : Val) (k_34 : Val) (g1 : Val) (a4 : Val) (g7 : Val) (a10 : Val) (g13 : Val) (a16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py_get_platform_L642_code k_21 k_26 k_31 k_33 k_34)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "name" (a4)) →
    (ConcreteCompare 88 (a4) (.str "nt") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "name" (a10)) →
    (ConcreteCompare 119 (a10) (.str "posix") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g13)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g13) "platform" (a16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (a16) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt k_21 k_26 k_31 k_33 k_34 g1 a4 g7 a10 g13 a16 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hcm_2 hlg_3 hga_4 hcm_5 hlg_6 hga_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py_get_platform_L642_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt8 rt9 rt11 rt14 rt15 k_21 k_26 k_31 k_33 k_34 g1 a4 g7 a10 g13 a16
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py_get_preferred_scheme_L299_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "prefix") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "prefix" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "base_prefix" (a10)) →
    (ConcreteCompare 119 (a6) (a10) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.str "venv") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt arg0 g3 a6 g7 a10 h0 hc hip hst hown hrec hexc hp_0 hcm_1 hlg_2 hga_3 hlg_4 hga_5 hcm_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___init___py_get_preferred_scheme_L299_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 rt11 arg0 g3 a6 g7 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt10 : Rt) (rt12 : Rt) (rt16 : Rt) (g1 : Val) (call3 : Val) (fmt5 : Val) (g7 : Val) (call9 : Val) (fmt11 : Val) (g13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___main___py__get_pybuilddir_L137_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "get_platform" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (∀ sv, (call3 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call3) (.null) (rt4) (rt6) (fmt5)) →
    (ConcreteGlobalRead (rt6) f "get_python_version" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (∀ sv, (call9 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call9) (.null) (rt10) (rt12) (fmt11)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "get_config_var" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [.str "Py_DEBUG"])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteCompare 88 (call15) (.str "1") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.str (String.join (([Val.str "build/lib.", fmt5, Val.str "-", fmt11] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 rt6 rt10 rt12 rt16 g1 call3 fmt5 g7 call9 fmt11 g13 call15 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4 hp_5 hfm_6 hlg_7 hcall_1 hp_11 hp_12 hfm_13 hp_14 hlg_15 hcall_2 hp_19 hcm_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt8 := rt6
  let rt14 := rt12
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___main___py__get_pybuilddir_L137_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 g1 call3 fmt5 g7 call9 fmt11 g13 call15
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_4 hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (k_2 : Val) (k_4 : Val) (k_5 : Val) (arg2 : Val) (arg10 : Val) (arg11 : Val) (arg12 : Val) (arg13 : Val) (arg14 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___main___py__parse_makefile_L29_code k_2 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (f.fast[10]? = some arg10) →
    (f.fast[11]? = some arg11) →
    (f.fast[12]? = some arg12) →
    (f.fast[13]? = some arg13) →
    (f.fast[14]? = some arg14) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } = rt1) →
    (2 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg10)) } = rt2) →
    (10 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg11)) } = rt3) →
    (11 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg12)) } = rt4) →
    (12 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg13)) } = rt5) →
    (13 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg14)) } = rt6) →
    (14 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "re" (.none) (Val.int 0) (rt6) (rt8) (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 10 } (ev7) (rt8))
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_2 k_4 k_5 arg2 arg10 arg11 arg12 arg13 arg14 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hime_18
  have hw := (PyLean.Bytecode.Wave22bg.w22bg_Lib_sysconfig___main___py__parse_makefile_L29_wp.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt8 k_2 k_4 k_5 arg2 arg10 arg11 arg12 arg13 arg14 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_18 fr))

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt11 : Rt) (rt15 : Rt) (rt20 : Rt) (rt23 : Rt) (rt26 : Rt) (rt28 : Rt) (rt32 : Rt) (rt34 : Rt) (rt42 : Rt) (rt48 : Rt) (rt49 : Rt) (rt54 : Rt) (rt58 : Rt) (rt65 : Rt) (rt76 : Rt) (rt81 : Rt) (rt84 : Rt) (rt87 : Rt) (rt89 : Rt) (rt94 : Rt) (rt99 : Rt) (rt104 : Rt) (rt106 : Rt) (rt110 : Rt) (rt112 : Rt) (rt116 : Rt) (rt119 : Rt) (rt122 : Rt) (rt133 : Rt) (rt135 : Rt) (rt139 : Rt) (rt142 : Rt) (rt145 : Rt) (rt147 : Rt) (rt154 : Rt) (rt156 : Rt) (rt160 : Rt) (rt162 : Rt) (rt167 : Rt) (rt170 : Rt) (rt173 : Rt) (rt175 : Rt) (rt180 : Rt) (rt182 : Rt) (k_6 : Val) (k_9 : Val) (k_15 : Val) (k_21 : Val) (mp1 : Val) (g4 : Val) (call6 : Val) (g8 : Val) (call10 : Val) (g12 : Val) (call14 : Val) (g16 : Val) (callkw19 : Val) (sm21 : Val) (sself22 : Val) (sm24 : Val) (sself25 : Val) (call27 : Val) (g29 : Val) (call31 : Val) (call33 : Val) (g35 : Val) (g39 : Val) (call41 : Val) (g43 : Val) (a46 : Val) (call47 : Val) (g50 : Val) (a53 : Val) (g55 : Val) (call57 : Val) (g59 : Val) (a62 : Val) (callkw64 : Val) (g66 : Val) (a69 : Val) (m71 : Val) (res73 : Val) (call75 : Val) (g77 : Val) (callkw80 : Val) (sm82 : Val) (sself83 : Val) (sm85 : Val) (sself86 : Val) (call88 : Val) (m91 : Val) (call93 : Val) (m96 : Val) (call98 : Val) (g100 : Val) (callkw103 : Val) (call105 : Val) (g107 : Val) (fmt109 : Val) (call111 : Val) (g113 : Val) (call115 : Val) (res117 : Val) (res120 : Val) (g123 : Val) (a126 : Val) (m128 : Val) (g130 : Val) (call132 : Val) (call134 : Val) (g136 : Val) (call138 : Val) (sm140 : Val) (sself141 : Val) (sm143 : Val) (sself144 : Val) (call146 : Val) (g148 : Val) (a151 : Val) (callkw153 : Val) (call155 : Val) (g157 : Val) (fmt159 : Val) (call161 : Val) (g163 : Val) (callkw166 : Val) (sm168 : Val) (sself169 : Val) (sm171 : Val) (sself172 : Val) (call174 : Val) (m177 : Val) (call179 : Val) (call181 : Val) (kw18 : List String) (kw63 : List String) (kw79 : List String) (kw102 : List String) (kw152 : List String) (kw165 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_sysconfig___main___py__generate_posix_vars_L150_code k_6 k_9 k_15 k_21)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "get_makefile_filename" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_parse_makefile" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [call6, mp1])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteGlobalRead (rt11) f "get_config_h_filename" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "open" (g16)) →
    (kwNames (k_6) (rt15) = .ok kw18 (rt15)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [call14, .str "utf-8"])) (kw18) (rt15) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw19) (specialName 1) (rt20) (rt23) (some (sm21, sself22))) →
    (ConcreteExtLookupSpecial ext (callkw19) (specialName 0) (rt23) (rt26) (some (sm24, sself25))) →
    (ConcreteExtCall2 ext (sm24) ((withSelf (sself25) [])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt28) f "parse_config_h" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [call27, mp1])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm21) ((withSelf (sself22) [.none, .none, .none])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteGlobalRead (rt34) f "_PYTHON_BUILD" (g35)) →
    (ConcreteTruthy (rt34) (g35) false) →
    (ConcreteGlobalRead (rt34) f "_get_sysconfigdata_name" (g39)) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [])) ([]) (rt34) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt42) f "types" (g43)) →
    (ConcreteAttrRead2 (rt42) (g43) "ModuleType" (a46)) →
    (ConcreteExtCall2 ext (a46) ((withSelf (.null) [call41])) ([]) (rt42) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrWrite (rt48) (rt49) (call47) "build_time_vars" (mp1)) →
    (ConcreteGlobalRead (rt49) f "sys" (g50)) →
    (ConcreteAttrRead2 (rt49) (g50) "modules" (a53)) →
    (ConcreteSetItem (rt49) (rt54) (a53) (call41) (call47)) →
    (ConcreteGlobalRead (rt54) f "_get_pybuilddir" (g55)) →
    (ConcreteExtCall2 ext (g55) ((withSelf (.null) [])) ([]) (rt54) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt58) f "os" (g59)) →
    (ConcreteAttrRead2 (rt58) (g59) "makedirs" (a62)) →
    (kwNames (k_9) (rt58) = .ok kw63 (rt58)) →
    (ConcreteExtCall2 ext (a62) ((withSelf (.null) [call57, .bool true])) (kw63) (rt58) (rt65) (callkw64)) →
    (rt65.pendingExc = .null) →
    (ConcreteGlobalRead (rt65) f "os" (g66)) →
    (ConcreteAttrRead2 (rt65) (g66) "path" (a69)) →
    (ConcreteMethodRead (rt65) (a69) "join" (m71)) →
    (ConcreteBinOp2 (rt65) 0 (call41) (.str ".py") (res73)) →
    (ConcreteExtCall2 ext (m71) ((withSelf (.null) [call57, res73])) ([]) (rt65) (rt76) (call75)) →
    (rt76.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt76) f "open" (g77)) →
    (kwNames (k_6) (rt76) = .ok kw79 (rt76)) →
    (ConcreteExtCall2 ext (g77) ((withSelf (.null) [call75, .str "w", .str "utf8"])) (kw79) (rt76) (rt81) (callkw80)) →
    (rt81.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw80) (specialName 1) (rt81) (rt84) (some (sm82, sself83))) →
    (ConcreteExtLookupSpecial ext (callkw80) (specialName 0) (rt84) (rt87) (some (sm85, sself86))) →
    (ConcreteExtCall2 ext (sm85) ((withSelf (sself86) [])) ([]) (rt87) (rt89) (call88)) →
    (rt89.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt89) (call88) "write" (m91)) →
    (ConcreteExtCall2 ext (m91) ((withSelf (.null) [.str "# system configuration generated and used by the sysconfig module\n"])) ([]) (rt89) (rt94) (call93)) →
    (rt94.pendingExc = .null) →
    (ConcreteMethodRead (rt94) (call88) "write" (m96)) →
    (ConcreteExtCall2 ext (m96) ((withSelf (.null) [.str "build_time_vars = "])) ([]) (rt94) (rt99) (call98)) →
    (rt99.pendingExc = .null) →
    (ConcreteGlobalRead (rt99) f "_print_config_dict" (g100)) →
    (kwNames (k_15) (rt99) = .ok kw102 (rt99)) →
    (ConcreteExtCall2 ext (g100) ((withSelf (.null) [mp1, call88])) (kw102) (rt99) (rt104) (callkw103)) →
    (rt104.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm82) ((withSelf (sself83) [.none, .none, .none])) ([]) (rt104) (rt106) (call105)) →
    (rt106.pendingExc = .null) →
    (ConcreteGlobalRead (rt106) f "print" (g107)) →
    (∀ sv, (call75 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call75) (.null) (rt106) (rt110) (fmt109)) →
    (ConcreteExtCall2 ext (g107) ((withSelf (.null) [.str (String.join (([Val.str "Written ", fmt109] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt110) (rt112) (call111)) →
    (rt112.pendingExc = .null) →
    (ConcreteGlobalRead (rt112) f "get_config_vars" (g113)) →
    (ConcreteExtCall2 ext (g113) ((withSelf (.null) [])) ([]) (rt112) (rt116) (call115)) →
    (rt116.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteBinOp2 (rt116) 26 (call115) (.str "BINDIR") (res117)) →
    (ConcreteSetItem (rt116) (rt119) (call115) (.str "projectbase") (res117)) →
    (ConcreteBinOp2 (rt119) 26 (call115) (.str "LIBPL") (res120)) →
    (ConcreteSetItem (rt119) (rt122) (call115) (.str "srcdir") (res120)) →
    (ConcreteGlobalRead (rt122) f "os" (g123)) →
    (ConcreteAttrRead2 (rt122) (g123) "path" (a126)) →
    (ConcreteMethodRead (rt122) (a126) "join" (m128)) →
    (ConcreteGlobalRead (rt122) f "_get_json_data_name" (g130)) →
    (ConcreteExtCall2 ext (g130) ((withSelf (.null) [])) ([]) (rt122) (rt133) (call132)) →
    (rt133.pendingExc = .null) →
    (ConcreteExtCall2 ext (m128) ((withSelf (.null) [call57, call132])) ([]) (rt133) (rt135) (call134)) →
    (rt135.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead (rt135) f "open" (g136)) →
    (ConcreteExtCall2 ext (g136) ((withSelf (.null) [call134, .str "w"])) ([]) (rt135) (rt139) (call138)) →
    (rt139.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call138) (specialName 1) (rt139) (rt142) (some (sm140, sself141))) →
    (ConcreteExtLookupSpecial ext (call138) (specialName 0) (rt142) (rt145) (some (sm143, sself144))) →
    (ConcreteExtCall2 ext (sm143) ((withSelf (sself144) [])) ([]) (rt145) (rt147) (call146)) →
    (rt147.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt147) f "json" (g148)) →
    (ConcreteAttrRead2 (rt147) (g148) "dump" (a151)) →
    (kwNames (k_21) (rt147) = .ok kw152 (rt147)) →
    (ConcreteExtCall2 ext (a151) ((withSelf (.null) [call115, call146, Val.int 2])) (kw152) (rt147) (rt154) (callkw153)) →
    (rt154.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm140) ((withSelf (sself141) [.none, .none, .none])) ([]) (rt154) (rt156) (call155)) →
    (rt156.pendingExc = .null) →
    (ConcreteGlobalRead (rt156) f "print" (g157)) →
    (∀ sv, (call134 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call134) (.null) (rt156) (rt160) (fmt159)) →
    (ConcreteExtCall2 ext (g157) ((withSelf (.null) [.str (String.join (([Val.str "Written ", fmt159] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt160) (rt162) (call161)) →
    (rt162.pendingExc = .null) →
    (ConcreteGlobalRead (rt162) f "open" (g163)) →
    (kwNames (k_6) (rt162) = .ok kw165 (rt162)) →
    (ConcreteExtCall2 ext (g163) ((withSelf (.null) [.str "pybuilddir.txt", .str "w", .str "utf8"])) (kw165) (rt162) (rt167) (callkw166)) →
    (rt167.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw166) (specialName 1) (rt167) (rt170) (some (sm168, sself169))) →
    (ConcreteExtLookupSpecial ext (callkw166) (specialName 0) (rt170) (rt173) (some (sm171, sself172))) →
    (ConcreteExtCall2 ext (sm171) ((withSelf (sself172) [])) ([]) (rt173) (rt175) (call174)) →
    (rt175.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt175) (call174) "write" (m177)) →
    (ConcreteExtCall2 ext (m177) ((withSelf (.null) [call57])) ([]) (rt175) (rt180) (call179)) →
    (rt180.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm168) ((withSelf (sself169) [.none, .none, .none])) ([]) (rt180) (rt182) (call181)) →
    (rt182.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 194) f none rt = .ok (.none) { rt182 with pyRecursionRemaining := (rt182).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt2 rt7 rt11 rt15 rt20 rt23 rt26 rt28 rt32 rt34 rt42 rt48 rt49 rt54 rt58 rt65 rt76 rt81 rt84 rt87 rt89 rt94 rt99 rt104 rt106 rt110 rt112 rt116 rt119 rt122 rt133 rt135 rt139 rt142 rt145 rt147 rt154 rt156 rt160 rt162 rt167 rt170 rt173 rt175 rt180 rt182 k_6 k_9 k_15 k_21 mp1 g4 call6 g8 call10 g12 call14 g16 callkw19 sm21 sself22 sm24 sself25 call27 g29 call31 call33 g35 g39 call41 g43 a46 call47 g50 a53 g55 call57 g59 a62 callkw64 g66 a69 m71 res73 call75 g77 callkw80 sm82 sself83 sm85 sself86 call88 m91 call93 m96 call98 g100 callkw103 call105 g107 fmt109 call111 g113 call115 res117 res120 g123 a126 m128 g130 call132 call134 g136 call138 sm140 sself141 sm143 sself144 call146 g148 a151 callkw153 call155 g157 fmt159 call161 g163 callkw166 sm168 sself169 sm171 sself172 call174 m177 call179 call181 kw18 kw63 kw79 kw102 kw152 kw165 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlg_3 hcall_0 hp_7 hp_8 hlg_9 hcall_1 hp_13 hlg_14 hcall_2 hp_18 hp_19 hlg_20 hp_21 hcall_3 hp_25 hls_26 hls_27 hcall_4 hp_31 hp_32 hlg_33 hcall_5 hp_37 hcall_6 hp_41 hlg_42 htr_43 hlg_44 hcall_7 hp_48 hp_49 hlg_50 hga_51 hcall_8 hp_55 hp_56 hsa_57 hlg_58 hga_59 hsi_60 hlg_61 hcall_9 hp_65 hp_66 hlg_67 hga_68 hp_69 hcall_10 hp_73 hlg_74 hga_75 hgm_76 hbo_77 hcall_11 hp_81 hp_82 hlg_83 hp_84 hcall_12 hp_88 hls_89 hls_90 hcall_13 hp_94 hp_95 hgm_96 hcall_14 hp_100 hgm_101 hcall_15 hp_105 hlg_106 hp_107 hcall_16 hp_111 hcall_17 hp_115 hlg_116 hp_117 hfm_118 hcall_18 hp_122 hlg_123 hcall_19 hp_127 hp_128 hbo_129 hsi_130 hbo_131 hsi_132 hlg_133 hga_134 hgm_135 hlg_136 hcall_20 hp_140 hcall_21 hp_144 hp_145 hlg_146 hcall_22 hp_150 hls_151 hls_152 hcall_23 hp_156 hp_157 hlg_158 hga_159 hp_160 hcall_24 hp_164 hcall_25 hp_168 hlg_169 hp_170 hfm_171 hcall_26 hp_175 hlg_176 hp_177 hcall_27 hp_181 hls_182 hls_183 hcall_28 hp_187 hp_188 hgm_189 hcall_29 hp_193 hcall_30 hp_197
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt7
  let rt13 := rt11
  let rt17 := rt15
  let rt30 := rt28
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt44 := rt42
  let rt45 := rt44
  let rt51 := rt49
  let rt52 := rt51
  let rt56 := rt54
  let rt60 := rt58
  let rt61 := rt60
  let rt67 := rt65
  let rt68 := rt67
  let rt70 := rt68
  let rt74 := rt70
  let rt78 := rt76
  let rt90 := rt89
  let rt95 := rt94
  let rt101 := rt99
  let rt108 := rt106
  let rt114 := rt112
  let rt118 := rt116
  let rt121 := rt119
  let rt124 := rt122
  let rt125 := rt124
  let rt127 := rt125
  let rt131 := rt127
  let rt137 := rt135
  let rt149 := rt147
  let rt150 := rt149
  let rt158 := rt156
  let rt164 := rt162
  let rt176 := rt175
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_sysconfig___main___py__generate_posix_vars_L150_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt20 rt23 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt45 rt48 rt49 rt51 rt52 rt54 rt56 rt58 rt60 rt61 rt65 rt67 rt68 rt70 rt74 rt76 rt78 rt81 rt84 rt87 rt89 rt90 rt94 rt95 rt99 rt101 rt104 rt106 rt108 rt110 rt112 rt114 rt116 rt118 rt119 rt121 rt122 rt124 rt125 rt127 rt131 rt133 rt135 rt137 rt139 rt142 rt145 rt147 rt149 rt150 rt154 rt156 rt158 rt160 rt162 rt164 rt167 rt170 rt173 rt175 rt176 rt180 rt182 k_6 k_9 k_15 k_21 mp1 g4 call6 g8 call10 g12 call14 g16 callkw19 sm21 sself22 sm24 sself25 call27 g29 call31 call33 g35 g39 call41 g43 a46 call47 g50 a53 g55 call57 g59 a62 callkw64 g66 a69 m71 .null res73 call75 g77 callkw80 sm82 sself83 sm85 sself86 call88 m91 .null call93 m96 .null call98 g100 callkw103 call105 g107 fmt109 call111 g113 call115 res117 res120 g123 a126 m128 .null g130 call132 call134 g136 call138 sm140 sself141 sm143 sself144 call146 g148 a151 callkw153 call155 g157 fmt159 call161 g163 callkw166 sm168 sself169 sm171 sself172 call174 m177 .null call179 call181 kw18 kw63 kw79 kw102 kw152 kw165
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_26) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_41 (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_48 hp_49 (concrete_loadGlobal_of_read _ _ _ _ hlg_50) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_55 hp_56 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_57) (concrete_loadGlobal_of_read _ _ _ _ hlg_58) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_59) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_65 hp_66 (concrete_loadGlobal_of_read _ _ _ _ hlg_67) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_68) hp_69 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_73 (concrete_loadGlobal_of_read _ _ _ _ hlg_74) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_75) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_76) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_77) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_81 hp_82 (concrete_loadGlobal_of_read _ _ _ _ hlg_83) hp_84 (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_88 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_89) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_90) (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_94 hp_95 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_96) (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_100 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_101) (concreteExtCall2_methodParts hcall_15 _) (concreteExtCall2_isFunction hcall_15 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_15) hp_105 (concrete_loadGlobal_of_read _ _ _ _ hlg_106) hp_107 (concreteExtCall2_methodParts hcall_16 _) (concreteExtCall2_isFunction hcall_16 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_16) hp_111 (concreteExtCall2_methodParts hcall_17 _) (concreteExtCall2_isFunction hcall_17 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_17) hp_115 (concrete_loadGlobal_of_read _ _ _ _ hlg_116) hp_117 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_118) (concreteExtCall2_methodParts hcall_18 _) (concreteExtCall2_isFunction hcall_18 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_18) hp_122 (concrete_loadGlobal_of_read _ _ _ _ hlg_123) (concreteExtCall2_methodParts hcall_19 _) (concreteExtCall2_isFunction hcall_19 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_19) hp_127 hp_128 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_129) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_130) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_131) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_132) (concrete_loadGlobal_of_read _ _ _ _ hlg_133) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_134) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_135) (concrete_loadGlobal_of_read _ _ _ _ hlg_136) (concreteExtCall2_methodParts hcall_20 _) (concreteExtCall2_isFunction hcall_20 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_20) hp_140 (concreteExtCall2_methodParts hcall_21 _) (concreteExtCall2_isFunction hcall_21 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_21) hp_144 hp_145 (concrete_loadGlobal_of_read _ _ _ _ hlg_146) (concreteExtCall2_methodParts hcall_22 _) (concreteExtCall2_isFunction hcall_22 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_22) hp_150 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_151) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_152) (concreteExtCall2_methodParts hcall_23 _) (concreteExtCall2_isFunction hcall_23 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_23) hp_156 hp_157 (concrete_loadGlobal_of_read _ _ _ _ hlg_158) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_159) hp_160 (concreteExtCall2_methodParts hcall_24 _) (concreteExtCall2_isFunction hcall_24 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_24) hp_164 (concreteExtCall2_methodParts hcall_25 _) (concreteExtCall2_isFunction hcall_25 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_25) hp_168 (concrete_loadGlobal_of_read _ _ _ _ hlg_169) hp_170 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_171) (concreteExtCall2_methodParts hcall_26 _) (concreteExtCall2_isFunction hcall_26 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_26) hp_175 (concrete_loadGlobal_of_read _ _ _ _ hlg_176) hp_177 (concreteExtCall2_methodParts hcall_27 _) (concreteExtCall2_isFunction hcall_27 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_27) hp_181 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_182) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_183) (concreteExtCall2_methodParts hcall_28 _) (concreteExtCall2_isFunction hcall_28 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_28) hp_187 hp_188 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_189) (concreteExtCall2_methodParts hcall_29 _) (concreteExtCall2_isFunction hcall_29 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_29) hp_193 (concreteExtCall2_methodParts hcall_30 _) (concreteExtCall2_isFunction hcall_30 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_30) hp_197

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_Whitespace___init___L156_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "raw" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_Whitespace___init___L156_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_Whitespace_indent_level_L185_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "norm" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_Whitespace_indent_level_L185_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_Whitespace_less_L239_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "n" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "n" (a4)) →
    (ConcreteCompare 188 (a2) (a4) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt arg0 a2 arg1 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_Whitespace_less_L239_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 arg0 a2 arg1 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py___getattr___L335_code k_1 k_2 k_6)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "6") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py___getattr___L335_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py__process_tokens_L280_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "tokenize" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py__process_tokens_L280_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_check_L68_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_check_L68_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (rt17 : Rt) (k_0 : Val) (fn1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (res11 : Val) (m14 : Val) (call16 : Val) (res18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_format_witnesses_L267_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (ConcreteExtCall2 ext (fn1) ((withSelf (arg0) [])) ([]) (rt2) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "len" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 148 (call7) (Val.int 1) (.bool false)) →
    (ConcreteBinOp2 (rt8) 0 (.str "at tab size") (.str " ") (res11)) →
    (ConcreteMethodRead (rt8) (.str ", ") "join" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call3])) ([]) (rt8) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteBinOp2 (rt17) 0 (res11) (call16) (res18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (res18) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt2 rt4 rt8 rt17 k_0 fn1 arg0 call3 g5 call7 res11 m14 call16 res18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0 hp_5 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13 hbo_14 hgm_15 hcall_2 hp_19 hbo_20
  let rt6 := rt4
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_format_witnesses_L267_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt17 rt19 k_0 fn1 arg0 call3 g5 call7 res11 m14 .null call16 res18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_main_L36_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "getopt" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tabnanny_py_main_L36_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo__posix_split_name_L1206_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo__posix_split_name_L1206_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt12 : Rt) (rt14 : Rt) (rt27 : Rt) (rt29 : Rt) (rt40 : Rt) (g1 : Val) (arg1 : Val) (g4 : Val) (res6 : Val) (m9 : Val) (arg2 : Val) (arg3 : Val) (call11 : Val) (call13 : Val) (g15 : Val) (g19 : Val) (res21 : Val) (m24 : Val) (call26 : Val) (call28 : Val) (g30 : Val) (arg0 : Val) (m35 : Val) (g37 : Val) (call39 : Val) (res41 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_create_gnu_header_L1128_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "GNU_MAGIC" (g1)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg1) (.str "magic") (g1)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "len" (g4)) →
    (ConcreteBinOp2 (rt3) 26 (arg1) (.str "linkname") (res6)) →
    (ConcreteMethodRead (rt3) (res6) "encode" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg2, arg3])) ([]) (rt3) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "LENGTH_LINK" (g15)) →
    (ConcreteCompare 148 (call13) (g15) (.bool false)) →
    (ConcreteGlobalRead (rt14) f "len" (g19)) →
    (ConcreteBinOp2 (rt14) 26 (arg1) (.str "name") (res21)) →
    (ConcreteMethodRead (rt14) (res21) "encode" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [arg2, arg3])) ([]) (rt14) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [call26])) ([]) (rt27) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteGlobalRead (rt29) f "LENGTH_NAME" (g30)) →
    (ConcreteCompare 148 (call28) (g30) (.bool false)) →
    (ConcreteMethodRead (rt29) (arg0) "_create_header" (m35)) →
    (ConcreteGlobalRead (rt29) f "GNU_FORMAT" (g37)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [arg1, g37, arg2, arg3])) ([]) (rt29) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteBinOp2 (rt40) 0 (.bytes []) (call39) (res41)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (res41) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt3 rt12 rt14 rt27 rt29 rt40 g1 arg1 g4 res6 m9 arg2 arg3 call11 call13 g15 g19 res21 m24 call26 call28 g30 arg0 m35 g37 call39 res41 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hsi_5 hp_6 hlg_7 hbo_8 hgm_9 hcall_0 hp_13 hcall_1 hp_17 hlg_18 hcm_19 hlg_20 hbo_21 hgm_22 hcall_2 hp_26 hcall_3 hp_30 hlg_31 hcm_32 hgm_33 hlg_34 hcall_4 hp_38 hbo_39
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt7 := rt5
  let rt8 := rt7
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt22 := rt20
  let rt23 := rt22
  let rt31 := rt29
  let rt32 := rt31
  let rt34 := rt32
  let rt38 := rt34
  let rt42 := rt40
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_create_gnu_header_L1128_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt8 rt12 rt14 rt16 rt17 rt20 rt22 rt23 rt27 rt29 rt31 rt32 rt34 rt38 rt40 rt42 g1 arg1 g4 res6 m9 .null arg2 arg3 call11 call13 g15 g19 res21 m24 .null call26 call28 g30 arg0 m35 .null g37 call39 res41
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_38 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_10 : Val) (k_11 : Val) (k_12 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_create_pax_header_L1142_code k_10 k_11 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "POSIX_MAGIC" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 k_10 k_11 k_12 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_create_pax_header_L1142_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_10 k_11 k_12 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt12 : Rt) (rt14 : Rt) (rt27 : Rt) (rt29 : Rt) (rt40 : Rt) (g1 : Val) (arg1 : Val) (g4 : Val) (res6 : Val) (m9 : Val) (arg2 : Val) (arg3 : Val) (call11 : Val) (call13 : Val) (g15 : Val) (g19 : Val) (res21 : Val) (m24 : Val) (call26 : Val) (call28 : Val) (g30 : Val) (arg0 : Val) (m35 : Val) (g37 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_create_ustar_header_L1115_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "POSIX_MAGIC" (g1)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg1) (.str "magic") (g1)) →
    (ConcreteGlobalRead (rt3) f "len" (g4)) →
    (ConcreteBinOp2 (rt3) 26 (arg1) (.str "linkname") (res6)) →
    (ConcreteMethodRead (rt3) (res6) "encode" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg2, arg3])) ([]) (rt3) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "LENGTH_LINK" (g15)) →
    (ConcreteCompare 148 (call13) (g15) (.bool false)) →
    (ConcreteGlobalRead (rt14) f "len" (g19)) →
    (ConcreteBinOp2 (rt14) 26 (arg1) (.str "name") (res21)) →
    (ConcreteMethodRead (rt14) (res21) "encode" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [arg2, arg3])) ([]) (rt14) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [call26])) ([]) (rt27) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteGlobalRead (rt29) f "LENGTH_NAME" (g30)) →
    (ConcreteCompare 148 (call28) (g30) (.bool false)) →
    (ConcreteMethodRead (rt29) (arg0) "_create_header" (m35)) →
    (ConcreteGlobalRead (rt29) f "USTAR_FORMAT" (g37)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [arg1, g37, arg2, arg3])) ([]) (rt29) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (call39) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt3 rt12 rt14 rt27 rt29 rt40 g1 arg1 g4 res6 m9 arg2 arg3 call11 call13 g15 g19 res21 m24 call26 call28 g30 arg0 m35 g37 call39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hsi_5 hlg_6 hbo_7 hgm_8 hcall_0 hp_12 hcall_1 hp_16 hlg_17 hcm_18 hlg_19 hbo_20 hgm_21 hcall_2 hp_25 hcall_3 hp_29 hlg_30 hcm_31 hgm_32 hlg_33 hcall_4 hp_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt7 := rt5
  let rt8 := rt7
  let rt16 := rt14
  let rt17 := rt16
  let rt20 := rt17
  let rt22 := rt20
  let rt23 := rt22
  let rt31 := rt29
  let rt32 := rt31
  let rt34 := rt32
  let rt38 := rt34
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_create_ustar_header_L1115_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt8 rt12 rt14 rt16 rt17 rt20 rt22 rt23 rt27 rt29 rt31 rt32 rt34 rt38 rt40 g1 arg1 g4 res6 m9 .null arg2 arg3 call11 call13 g15 g19 res21 m24 .null call26 call28 g30 arg0 m35 .null g37 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_get_info_L1070_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "mode" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_get_info_L1070_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg9 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (call7 : Val) (arg1 : Val) (arg10 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_replace_L1042_code)) →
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
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg9) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "copy" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "copy" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (11 < f.fast.size) →
    (((((if pyIs (rt8) (arg1) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    (((((if pyIs (rt8) (arg2) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    (((((if pyIs (rt8) (arg3) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    (((((if pyIs (rt8) (arg4) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    (((((if pyIs (rt8) (arg5) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    (((((if pyIs (rt8) (arg6) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    (((((if pyIs (rt8) (arg7) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    (((((if pyIs (rt8) (arg8) (arg10) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt8 arg9 g3 a6 arg0 call7 arg1 arg10 arg2 arg3 arg4 arg5 arg6 arg7 arg8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 htr_11 hlg_12 hga_13 hcall_0 hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_replace_L1042_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 arg9 g3 a6 arg0 call7 arg1 arg10 arg2 arg3 arg4 arg5 arg6 arg7 arg8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 hp_18 hp_19 hp_20 hp_21 hp_22 hp_23 hp_24 hp_25 hp_26

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_tobuf_L1098_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_info" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_TarInfo_tobuf_L1098_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile___init___L668_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "fileobj" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile___init___L668_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (rt14 : Rt) (rt18 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (arg1 : Val) (call6 : Val) (call8 : Val) (g10 : Val) (call12 : Val) (g15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile_readinto_L761_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "read" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g4)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call6])) ([]) (rt7) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "len" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteSetItem ({ rt13 with heap := (rt13).heap.push (.slice (.none) (call12) .none) }) (rt14) (arg1) (.ref (rt13).heap.size) (call8)) →
    (ConcreteGlobalRead (rt14) f "len" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call8])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt7 rt9 rt13 rt14 rt18 arg0 m2 g4 arg1 call6 call8 g10 call12 g15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hlg_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 hlg_13 hcall_2 hp_17 hsi_18 hlg_19 hcall_3 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt11 := rt9
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile_readinto_L761_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt14 rt16 rt18 arg0 m2 .null g4 arg1 call6 call8 g10 call12 g15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt16 : Rt) (rt17 : Rt) (arg2 : Val) (g1 : Val) (a4 : Val) (g7 : Val) (g9 : Val) (arg1 : Val) (call11 : Val) (arg0 : Val) (a14 : Val) (call15 : Val) (a19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile_seek_L714_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "SEEK_SET" (a4)) →
    (ConcreteCompare 88 (arg2) (a4) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "min" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "max" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "size" (a14)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call11, a14])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "position" (call15)) →
    (ConcreteAttrRead2 (rt17) (arg0) "position" (a19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (a19) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt12 rt16 rt17 arg2 g1 a4 g7 g9 arg1 call11 arg0 a14 call15 a19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcm_5 hlg_6 hlg_7 hcall_0 hp_11 hga_12 hcall_1 hp_16 hsa_17 hga_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt8
  let rt13 := rt12
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile_seek_L714_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt18 arg2 g1 a4 g7 g9 arg1 call11 arg0 a14 call15 a19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile_seekable_L706_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileobj" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "seekable" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__FileInFile_seekable_L706_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__LowLevelFile___init___L335_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__LowLevelFile___init___L335_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt17 : Rt) (rt24 : Rt) (rt25 : Rt) (k_10 : Val) (k_12 : Val) (arg0 : Val) (arg4 : Val) (arg3 : Val) (arg1 : Val) (arg2 : Val) (arg5 : Val) (mod16 : Val) (m21 : Val) (arg6 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream___init___L365_code k_10 k_12)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_extfileobj" (.bool true)) →
    ((arg4 : Val) ≠ Val.none) →
    (ConcreteCompare 88 (arg3) (.str "*") (.bool false)) →
    ((arg1 : Val) = Val.none) →
    (ConcreteAttrWrite (rt1) (rt4) (arg0) "name" (.str "")) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "mode" (arg2)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "comptype" (arg3)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "fileobj" (arg4)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "bufsize" (arg5)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "buf" (.bytes [])) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "pos" (Val.int 0)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "closed" (.bool false)) →
    (ConcreteCompare 88 (arg3) (.str "gz") (.bool false)) →
    (ConcreteCompare 88 (arg3) (.str "bz2") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "bz2" (.none) (Val.int 0) (rt11) (rt17) (mod16)) →
    (10 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (.str "r") (.bool false)) →
    (ConcreteMethodRead (rt17) (mod16) "BZ2Compressor" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg6])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrWrite (rt24) (rt25) (arg0) "cmp" (call23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt1 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt17 rt24 rt25 k_10 k_12 arg0 arg4 arg3 arg1 arg2 arg5 mod16 m21 arg6 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hsa_7 hp_8 hcm_9 hp_10 hsa_11 hsa_12 hsa_13 hsa_14 hsa_15 hsa_16 hsa_17 hsa_18 hcm_19 hcm_20 him_21 hp_22 hcm_23 hgm_24 hcall_0 hp_28 hsa_29
  let rt2 := rt1
  let rt12 := rt11
  let rt14 := rt12
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream___init___L365_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt14 rt17 rt18 rt20 rt24 rt25 k_10 k_12 arg0 arg4 arg3 arg1 arg2 arg5 mod16 m21 .null arg6 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_21 fr)) hp_22 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_28 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt18 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a8 : Val) (arg1 : Val) (m12 : Val) (call14 : Val) (sl16 : Val) (sl19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream___read_L613_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buf" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "buf" (a8)) →
    (3 < f.fast.size) →
    (ConcreteCompare 18 (call5) (arg1) (.bool false)) →
    (ConcreteMethodRead ({ rt6 with heap := (rt6).heap.push (.list ([a8] : List Val).toArray) }) (.bytes []) "join" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.ref (rt6).heap.size])) ([]) ({ rt6 with heap := (rt6).heap.push (.list ([a8] : List Val).toArray) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGetItem ({ rt15 with heap := (rt15).heap.push (.slice (arg1) (.none) .none) }) (call14) (.ref (rt15).heap.size) (sl16)) →
    (ConcreteAttrWrite ({ rt15 with heap := (rt15).heap.push (.slice (arg1) (.none) .none) }) (rt18) (arg0) "buf" (sl16)) →
    (ConcreteGetItem ({ rt18 with heap := (rt18).heap.push (.slice (.none) (arg1) .none) }) (call14) (.ref (rt18).heap.size) (sl19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (sl19) { { rt18 with heap := (rt18).heap.push (.slice (.none) (arg1) .none) } with pyRecursionRemaining := ({ rt18 with heap := (rt18).heap.push (.slice (.none) (arg1) .none) }).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt6 rt15 rt18 g1 arg0 a4 call5 a8 arg1 m12 call14 sl16 sl19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hga_9 hp_10 hcm_11 hgm_12 hcall_1 hp_16 hp_17 hgi_18 hsa_19 hgi_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := { rt7 with heap := (rt7).heap.push (.list ([a8] : List Val).toArray) }
  let rt11 := rt9
  let rt17 := { rt15 with heap := (rt15).heap.push (.slice (arg1) (.none) .none) }
  let rt20 := { rt18 with heap := (rt18).heap.push (.slice (.none) (arg1) .none) }
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream___read_L613_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 rt15 rt17 rt18 rt20 g1 arg0 a4 call5 a8 arg1 m12 .null call14 sl16 sl19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_20)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream___write_L480_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buf" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (a2) (arg1) (res3)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "buf" (res3)) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "buf" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "bufsize" (a13)) →
    (ConcreteCompare 148 (call10) (a13) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt5 rt11 arg0 a2 arg1 res3 g6 a9 call10 a13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hbo_3 hsa_4 hlg_5 hga_6 hcall_0 hp_10 hga_11 hcm_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream___write_L480_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt8 rt11 rt12 rt14 arg0 a2 arg1 res3 g6 a9 call10 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt14 : Rt) (rt19 : Rt) (rt26 : Rt) (rt35 : Rt) (rt37 : Rt) (rt42 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (a9 : Val) (neg10 : Val) (call12 : Val) (m16 : Val) (call18 : Val) (m23 : Val) (call25 : Val) (g29 : Val) (m32 : Val) (call34 : Val) (call36 : Val) (m39 : Val) (call41 : Val) (res43 : Val) (res47 : Val) (res51 : Val) (res55 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream__init_read_gz_L511_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "zlib" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "decompressobj" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "zlib" (a7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "MAX_WBITS" (a9)) →
    (ConcreteNeg (a9) (neg10)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [neg10])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "cmp" (call12)) →
    (ConcreteMethodRead (rt14) (arg0) "_Stream__read" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [Val.int 2])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteCompare 119 (call18) (.bytes [31, 139]) (.bool false)) →
    (ConcreteMethodRead (rt19) (arg0) "_Stream__read" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [Val.int 1])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteCompare 119 (call25) (.bytes [8]) (.bool false)) →
    (ConcreteGlobalRead (rt26) f "ord" (g29)) →
    (ConcreteMethodRead (rt26) (arg0) "_Stream__read" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [Val.int 1])) ([]) (rt26) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [call34])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt37) (arg0) "_Stream__read" (m39)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [Val.int 6])) ([]) (rt37) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (ConcreteBinOp2 (rt42) 1 (call36) (Val.int 4) (res43)) →
    (ConcreteTruthy (rt42) (res43) false) →
    (ConcreteBinOp2 (rt42) 1 (call36) (Val.int 8) (res47)) →
    (ConcreteTruthy (rt42) (res47) false) →
    (ConcreteBinOp2 (rt42) 1 (call36) (Val.int 16) (res51)) →
    (ConcreteTruthy (rt42) (res51) false) →
    (ConcreteBinOp2 (rt42) 1 (call36) (Val.int 2) (res55)) →
    (ConcreteTruthy (rt42) (res55) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt13 rt14 rt19 rt26 rt35 rt37 rt42 arg0 a2 m4 a7 a9 neg10 call12 m16 call18 m23 call25 g29 m32 call34 call36 m39 call41 res43 res47 res51 res55 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hga_4 hng_5 hcall_0 hp_9 hsa_10 hgm_11 hcall_1 hp_15 hcm_16 hgm_17 hcall_2 hp_21 hcm_22 hlg_23 hgm_24 hcall_3 hp_28 hcall_4 hp_32 hp_33 hgm_34 hcall_5 hp_38 hbo_39 htr_40 hbo_41 htr_42 hbo_43 htr_44 hbo_45 htr_46
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt8
  let rt15 := rt14
  let rt20 := rt19
  let rt22 := rt20
  let rt27 := rt26
  let rt30 := rt27
  let rt31 := rt30
  let rt38 := rt37
  let rt44 := rt42
  let rt46 := rt44
  let rt48 := rt46
  let rt50 := rt48
  let rt52 := rt50
  let rt54 := rt52
  let rt56 := rt54
  let rt58 := rt56
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream__init_read_gz_L511_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt11 rt13 rt14 rt15 rt19 rt20 rt22 rt26 rt27 rt30 rt31 rt35 rt37 rt38 rt42 rt44 rt46 rt48 rt50 rt52 rt54 rt56 rt58 arg0 a2 m4 .null a7 a9 neg10 call12 m16 .null call18 m23 .null call25 g29 m32 .null call34 call36 m39 .null call41 res43 res47 res51 res55
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 hp_33 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_34) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_40) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_42) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_44) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_46)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt21 : Rt) (rt22 : Rt) (rt32 : Rt) (rt34 : Rt) (rt43 : Rt) (rt50 : Rt) (rt63 : Rt) (rt64 : Rt) (rt74 : Rt) (rt80 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (a7 : Val) (a9 : Val) (a11 : Val) (a13 : Val) (neg14 : Val) (a17 : Val) (a19 : Val) (call20 : Val) (arg2 : Val) (g25 : Val) (a28 : Val) (g29 : Val) (call31 : Val) (call33 : Val) (m36 : Val) (res38 : Val) (res40 : Val) (call42 : Val) (a45 : Val) (m47 : Val) (call49 : Val) (g53 : Val) (a56 : Val) (m58 : Val) (a61 : Val) (call62 : Val) (m66 : Val) (a69 : Val) (m71 : Val) (call73 : Val) (g75 : Val) (res77 : Val) (call79 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream__init_write_gz_L447_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "zlib" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "compressobj" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "zlib" (a7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a7) "DEFLATED" (a9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "zlib" (a11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a11) "MAX_WBITS" (a13)) →
    (ConcreteNeg (a13) (neg14)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "zlib" (a17)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a17) "DEF_MEM_LEVEL" (a19)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1, a9, neg14, a19, Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "cmp" (call20)) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteCompare 58 (Val.int 0) (arg2) (.bool false)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "struct" (g25)) →
    (ConcreteAttrRead2 (rt22) (g25) "pack" (a28)) →
    (ConcreteGlobalRead (rt22) f "int" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [Val.int 0])) ([]) (rt22) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [.str "<L", call31])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt34) (arg0) "_Stream__write" (m36)) →
    (ConcreteBinOp2 (rt34) 0 (.bytes [31, 139, 8, 8]) (call33) (res38)) →
    (ConcreteBinOp2 (rt34) 0 (res38) (.bytes [2, 255]) (res40)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [res40])) ([]) (rt34) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteAttrRead2 (rt43) (arg0) "name" (a45)) →
    (ConcreteMethodRead (rt43) (a45) "endswith" (m47)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [.str ".gz"])) ([]) (rt43) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteTruthy (rt50) (call49) false) →
    (ConcreteGlobalRead (rt50) f "os" (g53)) →
    (ConcreteAttrRead2 (rt50) (g53) "path" (a56)) →
    (ConcreteMethodRead (rt50) (a56) "basename" (m58)) →
    (ConcreteAttrRead2 (rt50) (arg0) "name" (a61)) →
    (ConcreteExtCall2 ext (m58) ((withSelf (.null) [a61])) ([]) (rt50) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteAttrWrite (rt63) (rt64) (arg0) "name" (call62)) →
    (ConcreteMethodRead (rt64) (arg0) "_Stream__write" (m66)) →
    (ConcreteAttrRead2 (rt64) (arg0) "name" (a69)) →
    (ConcreteMethodRead (rt64) (a69) "encode" (m71)) →
    (ConcreteExtCall2 ext (m71) ((withSelf (.null) [.str "iso-8859-1", .str "replace"])) ([]) (rt64) (rt74) (call73)) →
    (rt74.pendingExc = .null) →
    (ConcreteGlobalRead (rt74) f "NUL" (g75)) →
    (ConcreteBinOp2 (rt74) 0 (call73) (g75) (res77)) →
    (ConcreteExtCall2 ext (m66) ((withSelf (.null) [res77])) ([]) (rt74) (rt80) (call79)) →
    (rt80.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 78) f none rt = .ok (.none) { rt80 with pyRecursionRemaining := (rt80).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt21 rt22 rt32 rt34 rt43 rt50 rt63 rt64 rt74 rt80 arg0 a2 m4 arg1 a7 a9 a11 a13 neg14 a17 a19 call20 arg2 g25 a28 g29 call31 call33 m36 res38 res40 call42 a45 m47 call49 g53 a56 m58 a61 call62 m66 a69 m71 call73 g75 res77 call79 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hga_5 hga_6 hga_7 hga_8 hng_9 hga_10 hga_11 hcall_0 hp_15 hsa_16 hp_17 hcm_18 hp_19 hlg_20 hga_21 hlg_22 hcall_1 hp_26 hcall_2 hp_30 hp_31 hgm_32 hbo_33 hbo_34 hcall_3 hp_38 hga_39 hgm_40 hcall_4 hp_44 htr_45 hlg_46 hga_47 hgm_48 hga_49 hcall_5 hp_53 hsa_54 hgm_55 hga_56 hgm_57 hcall_6 hp_61 hlg_62 hbo_63 hcall_7 hp_67
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt15 := rt12
  let rt16 := rt15
  let rt18 := rt16
  let rt23 := rt22
  let rt26 := rt23
  let rt27 := rt26
  let rt30 := rt27
  let rt35 := rt34
  let rt39 := rt35
  let rt41 := rt39
  let rt44 := rt43
  let rt46 := rt44
  let rt52 := rt50
  let rt54 := rt52
  let rt55 := rt54
  let rt57 := rt55
  let rt60 := rt57
  let rt65 := rt64
  let rt68 := rt65
  let rt70 := rt68
  let rt76 := rt74
  let rt78 := rt76
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream__init_write_gz_L447_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt12 rt15 rt16 rt18 rt21 rt22 rt23 rt26 rt27 rt30 rt32 rt34 rt35 rt39 rt41 rt43 rt44 rt46 rt50 rt52 rt54 rt55 rt57 rt60 rt63 rt64 rt65 rt68 rt70 rt74 rt76 rt78 rt80 arg0 a2 m4 .null arg1 a7 a9 a11 a13 neg14 a17 a19 call20 arg2 g25 a28 g29 call31 call33 m36 .null res38 res40 call42 a45 m47 .null call49 g53 a56 m58 .null a61 call62 m66 .null a69 m71 .null call73 g75 res77 call79
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_negative_of_neg P ext ctx _ _ _ hng_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_26 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_44 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_53 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_54) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_55) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_56) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_57) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_61 (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_63) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_67

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream__read_L568_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "comptype" (a2)) →
    (ConcreteCompare 88 (a2) (.str "tar") (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Stream__read" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt9 arg0 a2 m6 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream__read_L568_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 m6 .null arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream_seek_L546_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "pos" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream_seek_L546_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt13 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (g7 : Val) (arg1 : Val) (call9 : Val) (res11 : Val) (a15 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream_write_L470_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "comptype" (a2)) →
    (ConcreteCompare 88 (a2) (.str "gz") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pos" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteBinOp2 (rt10) 13 (a6) (call9) (res11)) →
    (ConcreteAttrWrite (rt10) (rt13) (arg0) "pos" (res11)) →
    (ConcreteAttrRead2 (rt13) (arg0) "comptype" (a15)) →
    (ConcreteCompare 119 (a15) (.str "tar") (.bool false)) →
    (ConcreteMethodRead (rt13) (arg0) "_Stream__write" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [arg1])) ([]) (rt13) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt10 rt13 rt22 arg0 a2 a6 g7 arg1 call9 res11 a15 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hga_4 hlg_5 hcall_0 hp_9 hbo_10 hsa_11 hga_12 hcm_13 hgm_14 hcall_1 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt12 := rt10
  let rt14 := rt13
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__Stream_write_L470_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt10 rt12 rt13 rt14 rt16 rt18 rt22 arg0 a2 a6 g7 arg1 call9 res11 a15 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt13 : Rt) (k_3 : Val) (g1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g9 : Val) (arg0 : Val) (callkw12 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__safe_print_L285_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "stdout" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a6, .str "encoding", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (1 < f.fast.size) →
    ((call7 : Val) = Val.none) →
    (ConcreteGlobalRead (rt8) f "print" (g9)) →
    (kwNames (k_3) (rt8) = .ok kw11 (rt8)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, .str " "])) (kw11) (rt8) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt8 rt13 k_3 g1 g3 a6 call7 g9 arg0 callkw12 kw11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hp_9 hlg_10 hp_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__safe_print_L285_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt13 k_3 g1 g3 a6 call7 g9 arg0 callkw12 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg1 : Val) (g1 : Val) (arg0 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__safe_read_L267_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_EXTHEADER_READ_CHUNK" (g1)) →
    (ConcreteCompare 58 (arg1) (g1) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "read" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt9 arg1 g1 arg0 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcm_3 hgm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py__safe_read_L267_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 arg1 g1 arg0 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg4 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_copyfileobj_L234_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) true) →
    (4 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P f rt arg4 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hp_3 hcm_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_copyfileobj_L234_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 arg4 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt20 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (arg1 : Val) (res7 : Val) (res9 : Val) (g13 : Val) (res15 : Val) (res17 : Val) (call19 : Val) (g21 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_itn_L192_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 0) (call3) (.bool true)) →
    (ConcreteBinOp2 (rt4) 10 (arg1) (Val.int 1) (res7)) →
    (ConcreteBinOp2 (rt4) 8 (Val.int 8) (res7) (res9)) →
    (ConcreteCompare 18 (call3) (res9) (.bool true)) →
    (ConcreteGlobalRead (rt4) f "bytes" (g13)) →
    (ConcreteBinOp2 (rt4) 10 (arg1) (Val.int 1) (res15)) →
    (ConcreteBinOp2 ({ rt4 with heap := (rt4).heap.push (.tuple ([res15, call3] : List Val).toArray) }) 6 (.str "%0*o") (.ref (rt4).heap.size) (res17)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [res17, .str "ascii"])) ([]) ({ rt4 with heap := (rt4).heap.push (.tuple ([res15, call3] : List Val).toArray) }) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteGlobalRead (rt20) f "NUL" (g21)) →
    (ConcreteBinOp2 (rt20) 0 (call19) (g21) (res23)) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (res23) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt4 rt20 g1 arg0 call3 arg1 res7 res9 g13 res15 res17 call19 g21 res23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hcm_8 hbo_9 hbo_10 hcm_11 hlg_12 hbo_13 hbo_14 hcall_1 hp_18 hlg_19 hbo_20 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := { rt16 with heap := (rt16).heap.push (.tuple ([res15, call3] : List Val).toArray) }
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_itn_L192_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 g1 arg0 call3 arg1 res7 res9 g13 res15 res17 call19 g21 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) hp_21

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m9 : Val) (arg1 : Val) (arg2 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_nts_L164_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "find" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.bytes [0]])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 119 (call4) (.int (-1)) (.bool false)) →
    (ConcreteMethodRead (rt5) (arg0) "decode" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg1, arg2])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 m9 arg1 arg2 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hcm_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_nts_L164_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 arg0 m2 .null call4 m9 .null arg1 arg2 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (arg0 : Val) (m2 : Val) (arg2 : Val) (arg3 : Val) (call4 : Val) (arg1 : Val) (sl6 : Val) (g8 : Val) (call10 : Val) (res12 : Val) (g14 : Val) (res16 : Val) (res18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_stn_L156_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ((arg0 : Val) ≠ Val.none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "encode" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGetItem ({ rt5 with heap := (rt5).heap.push (.slice (.none) (arg1) .none) }) (call4) (.ref (rt5).heap.size) (sl6)) →
    (ConcreteGlobalRead ({ rt5 with heap := (rt5).heap.push (.slice (.none) (arg1) .none) }) f "len" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [call4])) ([]) ({ rt5 with heap := (rt5).heap.push (.slice (.none) (arg1) .none) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteBinOp2 (rt11) 10 (arg1) (call10) (res12)) →
    (ConcreteGlobalRead (rt11) f "NUL" (g14)) →
    (ConcreteBinOp2 (rt11) 5 (res12) (g14) (res16)) →
    (ConcreteBinOp2 (rt11) 0 (sl6) (res16) (res18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (res18) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt5 rt11 arg0 m2 arg2 arg3 call4 arg1 sl6 g8 call10 res12 g14 res16 res18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hgi_11 hlg_12 hcall_1 hp_16 hbo_17 hlg_18 hbo_19 hbo_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := { rt5 with heap := (rt5).heap.push (.slice (.none) (arg1) .none) }
  let rt9 := rt7
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22bh.w22bh_Lib_tarfile_py_stn_L156_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 arg0 m2 .null arg2 arg3 call4 arg1 sl6 g8 call10 res12 g14 res16 res18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__dbg_L3105_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (a2)) →
    (ConcreteCompare 58 (arg1) (a2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P f rt k_1 arg1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__dbg_L3105_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt14 : Rt) (rt23 : Rt) (rt30 : Rt) (rt39 : Rt) (rt43 : Rt) (rt45 : Rt) (rt50 : Rt) (rt57 : Rt) (k_2 : Val) (k_4 : Val) (arg2 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (m20 : Val) (call22 : Val) (arg1 : Val) (m27 : Val) (call29 : Val) (arg0 : Val) (m34 : Val) (a37 : Val) (a41 : Val) (call44 : Val) (m47 : Val) (call49 : Val) (m54 : Val) (call56 : Val) (arg3 : Val) (cv38 : String) (cv42 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__extract_member_L2680_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "rstrip" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "/"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "replace" (m7)) →
    (ConcreteGlobalRead (rt5) f "os" (g9)) →
    (ConcreteAttrRead2 (rt5) (g9) "sep" (a12)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.str "/", a12])) ([]) (rt5) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "os" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "path" (a18)) →
    (ConcreteMethodRead (rt14) (a18) "dirname" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [call13])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt23) (call22) false) →
    (ConcreteMethodRead (rt23) (arg1) "islnk" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteTruthy (rt30) (call29) true) →
    (ConcreteMethodRead (rt30) (arg0) "_dbg" (m34)) →
    (ConcreteAttrRead2 (rt30) (arg1) "name" (a37)) →
    (ConcreteExtStr ext (a37) (rt30) (rt39) (.str cv38)) →
    (ConcreteAttrRead2 (rt39) (arg1) "linkname" (a41)) →
    (ConcreteExtStr ext (a41) (rt39) (rt43) (.str cv42)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [Val.int 1, .str (String.join (([Val.str cv38, Val.str " -> ", Val.str cv42] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteMethodRead (rt45) (arg1) "isreg" (m47)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [])) ([]) (rt45) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteTruthy (rt50) (call49) true) →
    (ConcreteMethodRead (rt50) (arg0) "makefile" (m54)) →
    (ConcreteExtCall2 ext (m54) ((withSelf (.null) [arg1, call13])) ([]) (rt50) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteTruthy (rt57) (arg3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt5 rt14 rt23 rt30 rt39 rt43 rt45 rt50 rt57 k_2 k_4 arg2 m2 call4 m7 g9 a12 call13 g15 a18 m20 call22 arg1 m27 call29 arg0 m34 a37 a41 call44 m47 call49 m54 call56 arg3 cv38 cv42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hgm_10 hlg_11 hga_12 hcall_1 hp_16 hp_17 hlg_18 hga_19 hgm_20 hcall_2 hp_24 hp_25 htr_26 hgm_27 hcall_3 hp_31 htr_32 hgm_33 hga_34 hst_35 hga_36 hst_37 hcall_4 hp_41 hgm_42 hcall_5 hp_46 htr_47 hgm_48 hcall_6 hp_52 htr_53
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt10 := rt6
  let rt11 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt25 := rt23
  let rt26 := rt25
  let rt32 := rt30
  let rt33 := rt32
  let rt36 := rt33
  let rt40 := rt39
  let rt46 := rt45
  let rt52 := rt50
  let rt53 := rt52
  let rt59 := rt57
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__extract_member_L2680_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt14 rt16 rt17 rt19 rt23 rt25 rt26 rt30 rt32 rt33 rt36 rt39 rt40 rt43 rt45 rt46 rt50 rt52 rt53 rt57 rt59 k_2 k_4 arg2 m2 .null call4 m7 .null g9 a12 call13 g15 a18 m20 .null call22 arg1 m27 .null call29 arg0 m34 .null a37 a41 call44 m47 .null call49 m54 .null call56 arg3 cv38 cv42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_37) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_47) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_52 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_53)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt19 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg2 : Val) (arg3 : Val) (call9 : Val) (arg0 : Val) (m12 : Val) (a15 : Val) (res16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__get_extract_tarinfo_L2579_code k_2)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [arg1, arg3])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (5 < f.fast.size) →
    ((call9 : Val) = Val.none) →
    (ConcreteMethodRead (rt10) (arg0) "_dbg" (m12)) →
    (ConcreteAttrRead2 (rt10) (arg1) "name" (a15)) →
    (ConcreteBinOp2 (rt10) 6 (.str "tarfile: Excluded %r") (a15) (res16)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [Val.int 2, res16])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (k_2) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 rt10 rt19 k_2 g1 arg1 g3 call5 arg2 arg3 call9 arg0 m12 a15 res16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hp_11 hp_12 hcall_1 hp_16 hp_17 hp_18 hgm_19 hga_20 hbo_21 hcall_2 hp_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt11 := rt10
  let rt14 := rt11
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__get_extract_tarinfo_L2579_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt17 rt19 k_2 g1 arg1 g3 call5 arg2 arg3 call9 arg0 m12 .null a15 res16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt23 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (arg1 : Val) (g7 : Val) (call9 : Val) (a14 : Val) (m16 : Val) (a19 : Val) (res20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__handle_fatal_error_L2636_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "errorlevel" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "OSError" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead2 (rt10) (arg1) "filename" (a14)) →
    ((a14 : Val) = Val.none) →
    (ConcreteMethodRead (rt10) (arg0) "_dbg" (m16)) →
    (ConcreteAttrRead2 (rt10) (arg1) "strerror" (a19)) →
    (ConcreteBinOp2 (rt10) 6 (.str "tarfile: %s") (a19) (res20)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [Val.int 1, res20])) ([]) (rt10) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt10 rt23 arg0 a2 g5 arg1 g7 call9 a14 m16 a19 res20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hga_11 hp_12 hgm_13 hga_14 hbo_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt21 := rt18
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__handle_fatal_error_L2636_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt21 rt23 arg0 a2 g5 arg1 g7 call9 a14 m16 .null a19 res20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (arg1 : Val) (res8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__handle_nonfatal_error_L2629_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "errorlevel" (a2)) →
    (ConcreteCompare 148 (a2) (Val.int 1) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dbg" (m6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "tarfile: %s") (arg1) (res8)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [Val.int 1, res8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt11 arg0 a2 m6 arg1 res8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hgm_4 hbo_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt5
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile__handle_nonfatal_error_L2629_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt11 arg0 a2 m6 .null arg1 res8 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (rt27 : Rt) (k_6 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg2 : Val) (a7 : Val) (g8 : Val) (a11 : Val) (m13 : Val) (arg1 : Val) (call15 : Val) (a18 : Val) (m22 : Val) (res24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_add_L2386_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_check" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "awx"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt5) (arg0) "name" (a7)) →
    ((a7 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt5) f "os" (g8)) →
    (ConcreteAttrRead2 (rt5) (g8) "path" (a11)) →
    (ConcreteMethodRead (rt5) (a11) "abspath" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg1])) ([]) (rt5) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteAttrRead2 (rt16) (arg0) "name" (a18)) →
    (ConcreteCompare 88 (call15) (a18) (.bool true)) →
    (ConcreteMethodRead (rt16) (arg0) "_dbg" (m22)) →
    (ConcreteBinOp2 (rt16) 6 (.str "tarfile: Skipped %r") (arg1) (res24)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [Val.int 2, res24])) ([]) (rt16) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 rt16 rt27 k_6 arg0 m2 call4 arg2 a7 g8 a11 m13 arg1 call15 a18 m22 res24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hga_9 hp_10 hlg_11 hga_12 hgm_13 hcall_1 hp_17 hga_18 hcm_19 hgm_20 hbo_21 hcall_2 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt12 := rt10
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  let rt25 := rt21
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_add_L2386_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt12 rt16 rt17 rt19 rt21 rt25 rt27 k_6 arg0 m2 .null call4 arg2 a7 g8 a11 m13 .null arg1 call15 a18 m22 .null res24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_5 : Val) (k_7 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_bz2open_L2084_code k_3 k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (k_7) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 k_3 k_5 k_7 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_bz2open_L2084_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_5 k_7 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_chown_L2872_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3, .str "geteuid"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt6 g1 g3 call5 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_chown_L2872_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 g1 g3 call5
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_extractall_L2485_code k_1 k_2 k_3 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (5 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_get_filter_function" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 k_1 k_2 k_3 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_extractall_L2485_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 k_3 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_7 : Val) (k_9 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_gzopen_L2050_code k_3 k_7 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (k_9) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 k_3 k_7 k_9 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_gzopen_L2050_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_7 k_9 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_8 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_list_L2342_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "REGTYPE" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 k_8 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_list_L2342_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_8 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt23 : Rt) (rt45 : Rt) (rt47 : Rt) (g1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (arg1 : Val) (a18 : Val) (m20 : Val) (call22 : Val) (g26 : Val) (a29 : Val) (res30 : Val) (g32 : Val) (a35 : Val) (arg2 : Val) (g36 : Val) (a39 : Val) (a41 : Val) (a43 : Val) (call44 : Val) (call46 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makedev_L2783_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3, .str "mknod"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "hasattr" (g9)) →
    (ConcreteGlobalRead (rt6) f "os" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [g11, .str "makedev"])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteAttrRead2 (rt14) (arg1) "mode" (a18)) →
    (3 < f.fast.size) →
    ((a18 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt14) (arg1) "isblk" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt14) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteTruthy (rt23) (call22) false) →
    (ConcreteGlobalRead (rt23) f "stat" (g26)) →
    (ConcreteAttrRead2 (rt23) (g26) "S_IFCHR" (a29)) →
    (ConcreteBinOp2 (rt23) 20 (a18) (a29) (res30)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt23) f "os" (g32)) →
    (ConcreteAttrRead2 (rt23) (g32) "mknod" (a35)) →
    (ConcreteGlobalRead (rt23) f "os" (g36)) →
    (ConcreteAttrRead2 (rt23) (g36) "makedev" (a39)) →
    (ConcreteAttrRead2 (rt23) (arg1) "devmajor" (a41)) →
    (ConcreteAttrRead2 (rt23) (arg1) "devminor" (a43)) →
    (ConcreteExtCall2 ext (a39) ((withSelf (.null) [a41, a43])) ([]) (rt23) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteExtCall2 ext (a35) ((withSelf (.null) [arg2, res30, call44])) ([]) (rt45) (rt47) (call46)) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt6 rt14 rt23 rt45 rt47 g1 g3 call5 g9 g11 call13 arg1 a18 m20 call22 g26 a29 res30 g32 a35 arg2 g36 a39 a41 a43 call44 call46 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hga_16 hp_17 hp_18 hgm_19 hcall_2 hp_23 htr_24 hlg_25 hga_26 hbo_27 hp_28 hlg_29 hga_30 hlg_31 hga_32 hga_33 hga_34 hcall_3 hp_38 hcall_4 hp_42
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt25 := rt23
  let rt27 := rt25
  let rt28 := rt27
  let rt31 := rt28
  let rt33 := rt31
  let rt34 := rt33
  let rt37 := rt34
  let rt38 := rt37
  let rt40 := rt38
  let rt42 := rt40
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makedev_L2783_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt23 rt25 rt27 rt28 rt31 rt33 rt34 rt37 rt38 rt40 rt42 rt45 rt47 g1 g3 call5 g9 g11 call13 arg1 a18 m20 .null call22 g26 a29 res30 g32 a35 arg2 g36 a39 a41 a43 call44 call46
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_42

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt15 : Rt) (rt18 : Rt) (rt21 : Rt) (rt23 : Rt) (rt33 : Rt) (rt35 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (a7 : Val) (call8 : Val) (a11 : Val) (g12 : Val) (arg2 : Val) (call14 : Val) (sm16 : Val) (sself17 : Val) (sm19 : Val) (sself20 : Val) (call22 : Val) (a25 : Val) (g26 : Val) (a29 : Val) (g30 : Val) (call32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makefile_L2751_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fileobj" (a2)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "seek" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "offset_data" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "copybufsize" (a11)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "bltn_open" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg2, .str "wb"])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call14) (specialName 1) (rt15) (rt18) (some (sm16, sself17))) →
    (ConcreteExtLookupSpecial ext (call14) (specialName 0) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt23) (arg1) "sparse" (a25)) →
    ((a25 : Val) = Val.none) →
    (ConcreteGlobalRead (rt23) f "copyfileobj" (g26)) →
    (ConcreteAttrRead2 (rt23) (arg1) "size" (a29)) →
    (ConcreteGlobalRead (rt23) f "ReadError" (g30)) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [a2, call22, a29, g30, a11])) ([]) (rt23) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm16) ((withSelf (sself17) [.none, .none, .none])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt9 rt15 rt18 rt21 rt23 rt33 rt35 arg0 a2 m4 arg1 a7 call8 a11 g12 arg2 call14 sm16 sself17 sm19 sself20 call22 a25 g26 a29 g30 call32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hgm_5 hga_6 hcall_0 hp_10 hga_11 hp_12 hlg_13 hcall_1 hp_17 hls_18 hls_19 hcall_2 hp_23 hp_24 hga_25 hp_26 hlg_27 hga_28 hlg_29 hcall_3 hp_33 hcall_4 hp_37
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  let rt13 := rt10
  let rt24 := rt23
  let rt27 := rt24
  let rt28 := rt27
  let rt31 := rt28
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makefile_L2751_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt10 rt13 rt15 rt18 rt21 rt23 rt24 rt27 rt28 rt31 rt33 rt35 arg0 a2 m4 .null arg1 a7 call8 a11 g12 arg2 call14 sm16 sself17 sm19 sself20 call22 a25 g26 a29 g30 call32 call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_18) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makelink_L2801_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "makelink_with_filter" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, arg2, .none, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 arg2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makelink_L2801_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 arg0 m2 .null arg1 arg2 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (rt32 : Rt) (k_4 : Val) (k_5 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (g8 : Val) (a11 : Val) (m13 : Val) (arg2 : Val) (call15 : Val) (a20 : Val) (g21 : Val) (a24 : Val) (g27 : Val) (a30 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makelink_with_filter_L2804_code k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (5 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "issym" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    (ConcreteGlobalRead (rt5) f "os" (g8)) →
    (ConcreteAttrRead2 (rt5) (g8) "path" (a11)) →
    (ConcreteMethodRead (rt5) (a11) "lexists" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg2])) ([]) (rt5) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) false) →
    (ConcreteAttrRead2 (rt16) (arg1) "linkname" (a20)) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "os" (g21)) →
    (ConcreteAttrRead2 (rt16) (g21) "name" (a24)) →
    (ConcreteCompare 88 (a24) (.str "nt") (.bool false)) →
    (ConcreteGlobalRead (rt16) f "os" (g27)) →
    (ConcreteAttrRead2 (rt16) (g27) "symlink" (a30)) →
    (ConcreteExtCall2 ext (a30) ((withSelf (.null) [a20, arg2])) ([]) (rt16) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt5 rt16 rt32 k_4 k_5 arg1 m2 call4 g8 a11 m13 arg2 call15 a20 g21 a24 g27 a30 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hgm_11 hcall_1 hp_15 htr_16 hga_17 hp_18 hlg_19 hga_20 hcm_21 hlg_22 hga_23 hcall_2 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := rt16
  let rt19 := rt18
  let rt22 := rt19
  let rt23 := rt22
  let rt25 := rt23
  let rt28 := rt25
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_makelink_with_filter_L2804_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt16 rt18 rt19 rt22 rt23 rt25 rt28 rt29 rt32 k_4 k_5 arg1 m2 .null call4 g8 a11 m13 .null arg2 call15 a20 g21 a24 g27 a30 call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_3 : Val) (k_4 : Val) (k_20 : Val) (k_21 : Val) (k_22 : Val) (k_23 : Val) (k_24 : Val) (arg0 : Val) (arg1 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_open_L1932_code k_3 k_4 k_20 k_21 k_22 k_23 k_24)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (ConcreteTruthyErr (rt1) (rt3) (arg1) (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 4 } (ev2) (rt3))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt1 rt3 k_3 k_4 k_20 k_21 k_22 k_23 k_24 arg0 arg1 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htre_4
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_open_L1932_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_3 k_4 k_20 k_21 k_22 k_23 k_24 arg0 arg1 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_4)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_5 : Val) (k_7 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_xzopen_L2112_code k_3 k_5 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (k_7) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 k_3 k_5 k_7 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22bi.w22bi_Lib_tarfile_py_TarFile_xzopen_L2112_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_5 k_7 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard173_bridge_count : Nat := 75
def shard173_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard173_bridge_thm : shard173_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-173"
    pyFile := "Lib/subprocess.py"
    pyFns := ["libBridgesExt_shard_173"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (50 ok, 25 err; 28 pure, 47 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt173.lean"
    status := .proven
    prop := ``shard173_bridge_spec
    thm := some ``shard173_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt173
