import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22ar
import PyLean.Bytecode.Wave22as
import PyLean.Bytecode.Wave22at

/-!
PyLean.Tier2.LibBridgesExt166 — Auto-generated ConcreteBridgeExt2 Shards (Shard 166, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt166

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_Pdb_completenames_L1318_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_Pdb_completenames_L1318_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_2 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_Pdb_default_L1125_code k_0 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (k_0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 k_0 k_2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_Pdb_default_L1125_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_Pdb_setup_L654_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "forget" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_Pdb_setup_L654_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__ModuleTarget___init___L246_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_target" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__ModuleTarget___init___L246_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_1 : Val) (cf2 : Val) (arg2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__PdbInteractiveConsole___init___L321_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_message" (arg2) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt4 k_1 cf2 arg2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsae_5
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__PdbInteractiveConsole___init___L321_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_1 cf2 arg2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_5)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt16 : Rt) (k_4 : Val) (k_5 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val) (arg0 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__PdbInteractiveConsole_more_lines_L331_code k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "rstrip" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str " \t"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 148 (call8) (Val.int 0) (.bool false)) →
    (ConcreteMethodRead (rt9) (arg0) "compile" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg1, .str "<stdin>", .str "single"])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.bool (((if pyIs (rt16) (call15) (.none) then 1 else 0) ^^^ 0) != 0)) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt5 rt9 rt16 k_4 k_5 arg1 m2 call4 g6 call8 arg0 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hp_13 hcm_14 hgm_15 hcall_2 hp_19 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__PdbInteractiveConsole_more_lines_L331_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt16 k_4 k_5 arg1 m2 .null call4 g6 call8 arg0 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (k_1 : Val) (cf2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (callkw9 : Val) (kw8 : List String) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__PdbInteractiveConsole_write_L325_code k_1)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_message" (a4)) →
    ((a4 : Val) ≠ Val.none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_message" (m6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw8 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1, .str ""])) (kw8) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt10 k_1 cf2 arg0 a4 m6 arg1 callkw9 kw8 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hga_5 hp_6 hgm_7 hp_8 hcall_0 hp_12
  let rt3 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__PdbInteractiveConsole_write_L325_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt10 k_1 cf2 arg0 a4 m6 .null arg1 callkw9 kw8 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt20 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g12 : Val) (a15 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__ScriptTarget__check_L199_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "exists" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (ConcreteGlobalRead (rt9) f "os" (g12)) →
    (ConcreteAttrRead2 (rt9) (g12) "path" (a15)) →
    (ConcreteMethodRead (rt9) (a15) "isdir" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg0])) ([]) (rt9) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt9 rt20 g1 a4 m6 arg0 call8 g12 a15 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hgm_11 hcall_1 hp_15 htr_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py__ScriptTarget__check_L199_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt16 rt20 rt22 g1 a4 m6 .null arg0 call8 g12 a15 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (ev2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_find_function_L136_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss (rt1) (rt3) f "re" (ev2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 3 } (ev2) (rt3))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt1 rt3 k_1 k_3 arg0 ev2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22ar.w22ar_Lib_pdb_py_find_function_L136_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 k_3 arg0 ev2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg0 : Val) (m8 : Val) (m11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__error_exc_L2283_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "exception" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "error" (m8)) →
    (ConcreteMethodRead (rt6) (arg0) "_format_exc" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call5])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt14 rt16 g1 a4 call5 arg0 m8 m11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hgm_8 hgm_9 hcall_1 hp_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__error_exc_L2283_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt14 rt16 g1 a4 call5 arg0 m8 .null m11 .null call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (g1 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (a10 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__getval_L2267_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "eval" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curframe" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "f_globals" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curframe" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "f_locals" (a10)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, a6, a10])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt12 g1 arg1 arg0 a4 a6 a8 a10 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hga_5 hga_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__getval_L2267_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt9 rt12 g1 arg1 arg0 a4 a6 a8 a10 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__help_message_from_doc_L2793_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "rstrip" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__help_message_from_doc_L2793_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (ev1 : Val) (g3 : Val) (arg2 : Val) (m9 : Val) (call11 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__prompt_for_confirmation_L1844_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "input" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "EOFError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (arg2) "strip" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (call11) "lower" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt2 rt5 rt7 rt12 rt17 ev1 g3 arg2 m9 call11 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hlge_1 hlg_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt8 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__prompt_for_confirmation_L1844_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt12 rt13 rt17 ev1 g3 arg2 m9 .null call11 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt11 : Rt) (rt20 : Rt) (rt29 : Rt) (rt40 : Rt) (rt41 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (a13 : Val) (a15 : Val) (res16 : Val) (res18 : Val) (m22 : Val) (a25 : Val) (a27 : Val) (call28 : Val) (m31 : Val) (a34 : Val) (a36 : Val) (res37 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__select_frame_L1924_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (Val.int 0) (arg1) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stack" (a6)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteCompare 18 (arg1) (call7) (.bool true)) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "curindex" (arg1)) →
    (ConcreteAttrRead2 (rt11) (arg0) "stack" (a13)) →
    (ConcreteAttrRead2 (rt11) (arg0) "curindex" (a15)) →
    (ConcreteBinOp2 (rt11) 26 (a13) (a15) (res16)) →
    (ConcreteBinOp2 (rt11) 26 (res16) (Val.int 0) (res18)) →
    (ConcreteAttrWrite (rt11) (rt20) (arg0) "curframe" (res18)) →
    (ConcreteMethodRead (rt20) (arg0) "set_convenience_variable" (m22)) →
    (ConcreteAttrRead2 (rt20) (arg0) "curframe" (a25)) →
    (ConcreteAttrRead2 (rt20) (arg0) "curframe" (a27)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [a25, .str "_frame", a27])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteMethodRead (rt29) (arg0) "print_stack_entry" (m31)) →
    (ConcreteAttrRead2 (rt29) (arg0) "stack" (a34)) →
    (ConcreteAttrRead2 (rt29) (arg0) "curindex" (a36)) →
    (ConcreteBinOp2 (rt29) 26 (a34) (a36) (res37)) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [res37])) ([]) (rt29) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteAttrWrite (rt40) (rt41) (arg0) "lineno" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt8 rt11 rt20 rt29 rt40 rt41 arg1 g3 arg0 a6 call7 a13 a15 res16 res18 m22 a25 a27 call28 m31 a34 a36 res37 call39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hsa_10 hga_11 hga_12 hbo_13 hbo_14 hsa_15 hgm_16 hga_17 hga_18 hcall_1 hp_22 hgm_23 hga_24 hga_25 hbo_26 hcall_2 hp_30 hsa_31
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt9 := rt8
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt19 := rt17
  let rt21 := rt20
  let rt24 := rt21
  let rt26 := rt24
  let rt30 := rt29
  let rt33 := rt30
  let rt35 := rt33
  let rt38 := rt35
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb__select_frame_L1924_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt12 rt14 rt17 rt19 rt20 rt21 rt24 rt26 rt29 rt30 rt33 rt35 rt38 rt40 rt41 arg1 g3 arg0 a6 call7 a13 a15 res16 res18 m22 .null a25 a27 call28 m31 .null a34 a36 res37 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt15 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (arg3 : Val) (g3 : Val) (a6 : Val) (arg1 : Val) (arg2 : Val) (call7 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_checkline_L1695_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curframe" (a2)) →
    (4 < f.fast.size) →
    ((arg3 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "linecache" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "getline" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteMethodRead (rt8) (arg0) "message" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "End of file"])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (Val.int 0) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt8 rt15 k_3 arg0 a2 arg3 g3 a6 arg1 arg2 call7 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hp_6 hlg_7 hga_8 hcall_0 hp_12 hp_13 htr_14 hgm_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_checkline_L1695_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt11 rt15 k_3 arg0 a2 arg3 g3 a6 arg1 arg2 call7 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_defaultFile_L1638_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curframe" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "f_code" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "co_filename" (a6)) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (a6) (.str "<string>") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (a6) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P f rt arg0 a2 a4 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hga_3 hp_4 hcm_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_defaultFile_L1638_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 arg0 a2 a4 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_alias_L2552_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_5 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_alias_L2552_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_commands_L1454_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_commands_L1454_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (res3 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_down_L2000_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curindex" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a2) (Val.int 1) (res3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stack" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteCompare 88 (res3) (call9) (.bool true)) →
    (ConcreteMethodRead (rt10) (arg0) "error" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [.str "Newest frame"])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt10 rt17 arg0 a2 res3 g5 a8 call9 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hlg_3 hga_4 hcall_0 hp_8 hcm_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_down_L2000_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt11 rt13 rt17 arg0 a2 res3 g5 a8 call9 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt13 : Rt) (rt20 : Rt) (rt24 : Rt) (rt26 : Rt) (rt31 : Rt) (rt33 : Rt) (rt38 : Rt) (k_1 : Val) (k_4 : Val) (k_5 : Val) (mp1 : Val) (arg0 : Val) (a5 : Val) (a7 : Val) (a10 : Val) (a12 : Val) (g14 : Val) (a17 : Val) (callkw19 : Val) (a22 : Val) (mod23 : Val) (impv25 : Val) (m28 : Val) (call30 : Val) (call32 : Val) (m35 : Val) (call37 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_interact_L2529_code k_1 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrRead2 (rt2) (arg0) "curframe" (a5)) →
    (ConcreteAttrRead2 (rt2) (a5) "f_globals" (a7)) →
    (ConcreteExtDictUpdate ext (mp1) (a7) (rt2) (rt8)) →
    (ConcreteAttrRead2 (rt8) (arg0) "curframe" (a10)) →
    (ConcreteAttrRead2 (rt8) (a10) "f_locals" (a12)) →
    (ConcreteExtDictUpdate ext (mp1) (a12) (rt8) (rt13)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "_PdbInteractiveConsole" (g14)) →
    (ConcreteAttrRead2 (rt13) (arg0) "message" (a17)) →
    (kwNames (k_1) (rt13) = .ok kw18 (rt13)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [mp1, a17])) (kw18) (rt13) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt20) (arg0) "pyrepl_input" (a22)) →
    ((a22 : Val) ≠ Val.none) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "_pyrepl.simple_interact" (k_4) (Val.int 0) (rt20) (rt24) (mod23)) →
    (ConcreteExtIsLazyImport ext (mod23) (rt24) (rt24) false) →
    (ConcreteExtImportFrom ext (mod23) "run_multiline_interactive_console" (rt24) (rt26) (impv25)) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt26) (arg0) "message" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [.str "*pdb interact start*"])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteExtCall2 ext (impv25) ((withSelf (.null) [callkw19])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteMethodRead (rt33) (arg0) "message" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [.str "*exit from pdb interact command*"])) ([]) (rt33) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt2 rt8 rt13 rt20 rt24 rt26 rt31 rt33 rt38 k_1 k_4 k_5 mp1 arg0 a5 a7 a10 a12 g14 a17 callkw19 a22 mod23 impv25 m28 call30 call32 m35 call37 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_3 hga_4 hdu_5 hga_6 hga_7 hdu_8 hp_9 hlg_10 hga_11 hp_12 hcall_0 hp_16 hp_17 hp_18 hp_19 hga_20 hp_21 him_22 hlz_23 hif_24 hp_25 hgm_26 hcall_1 hp_30 hcall_2 hp_34 hgm_35 hcall_3 hp_39
  let rt3 := rt2
  let rt4 := rt3
  let rt6 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt15 := rt13
  let rt16 := rt15
  let rt21 := rt20
  let rt27 := rt26
  let rt34 := rt33
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_interact_L2529_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt6 rt8 rt9 rt11 rt13 rt15 rt16 rt20 rt21 rt24 rt26 rt27 rt31 rt33 rt34 rt38 k_1 k_4 k_5 mp1 arg0 a5 a7 a10 a12 g14 a17 callkw19 a22 mod23 impv25 m28 .null call30 call32 m35 .null call37 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_dictUpdate_of_ext P ext ctx hdu_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_dictUpdate_of_ext P ext ctx hdu_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 hp_18 hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_22 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_23) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_24) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_30 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_39

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt24 : Rt) (rt34 : Rt) (rt45 : Rt) (rt51 : Rt) (rt53 : Rt) (rt54 : Rt) (rt58 : Rt) (rt65 : Rt) (arg0 : Val) (arg1 : Val) (a5 : Val) (a9 : Val) (res10 : Val) (res12 : Val) (a15 : Val) (a17 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (g25 : Val) (a28 : Val) (a30 : Val) (a32 : Val) (call33 : Val) (m36 : Val) (res38 : Val) (sl40 : Val) (a43 : Val) (call44 : Val) (g46 : Val) (g48 : Val) (call50 : Val) (call52 : Val) (g55 : Val) (call57 : Val) (m62 : Val) (call64 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_list_L2327_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "lastcmd" (.str "list")) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt1) (arg1) false) →
    (ConcreteAttrRead2 (rt1) (arg0) "lineno" (a5)) →
    ((a5 : Val) ≠ Val.none) →
    (ConcreteCompare 88 (arg1) (.str ".") (.bool false)) →
    (ConcreteAttrRead2 (rt1) (arg0) "lineno" (a9)) →
    (ConcreteBinOp2 (rt1) 0 (a9) (Val.int 1) (res10)) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt1) 0 (res10) (Val.int 10) (res12)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt1) (arg0) "curframe" (a15)) →
    (ConcreteAttrRead2 (rt1) (a15) "f_code" (a17)) →
    (ConcreteAttrRead2 (rt1) (a17) "co_filename" (a19)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt1) (arg0) "get_file_breaks" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [a19])) ([]) (rt1) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "linecache" (g25)) →
    (ConcreteAttrRead2 (rt24) (g25) "getlines" (a28)) →
    (ConcreteAttrRead2 (rt24) (arg0) "curframe" (a30)) →
    (ConcreteAttrRead2 (rt24) (a30) "f_globals" (a32)) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [a19, a32])) ([]) (rt24) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt34) (arg0) "_print_lines" (m36)) →
    (ConcreteBinOp2 (rt34) 10 (res10) (Val.int 1) (res38)) →
    (ConcreteGetItem ({ rt34 with heap := (rt34).heap.push (.slice (res38) (res12) .none) }) (call33) (.ref (rt34).heap.size) (sl40)) →
    (ConcreteAttrRead2 ({ rt34 with heap := (rt34).heap.push (.slice (res38) (res12) .none) }) (arg0) "curframe" (a43)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [sl40, res10, call23, a43])) ([]) ({ rt34 with heap := (rt34).heap.push (.slice (res38) (res12) .none) }) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteGlobalRead (rt45) f "min" (g46)) →
    (ConcreteGlobalRead (rt45) f "len" (g48)) →
    (ConcreteExtCall2 ext (g48) ((withSelf (.null) [call33])) ([]) (rt45) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteExtCall2 ext (g46) ((withSelf (.null) [res12, call50])) ([]) (rt51) (rt53) (call52)) →
    (rt53.pendingExc = .null) →
    (ConcreteAttrWrite (rt53) (rt54) (arg0) "lineno" (call52)) →
    (ConcreteGlobalRead (rt54) f "len" (g55)) →
    (ConcreteExtCall2 ext (g55) ((withSelf (.null) [call33])) ([]) (rt54) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (ConcreteCompare 18 (call57) (res12) (.bool false)) →
    (ConcreteMethodRead (rt58) (arg0) "_validate_file_mtime" (m62)) →
    (ConcreteExtCall2 ext (m62) ((withSelf (.null) [])) ([]) (rt58) (rt65) (call64)) →
    (rt65.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 79) f none rt = .ok (.none) { rt65 with pyRecursionRemaining := (rt65).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt1 rt24 rt34 rt45 rt51 rt53 rt54 rt58 rt65 arg0 arg1 a5 a9 res10 res12 a15 a17 a19 m21 call23 g25 a28 a30 a32 call33 m36 res38 sl40 a43 call44 g46 g48 call50 call52 g55 call57 m62 call64 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hp_3 htr_4 hga_5 hp_6 hcm_7 hga_8 hbo_9 hp_10 hbo_11 hp_12 hga_13 hga_14 hga_15 hp_16 hgm_17 hcall_0 hp_21 hp_22 hlg_23 hga_24 hga_25 hga_26 hcall_1 hp_30 hp_31 hgm_32 hbo_33 hgi_34 hga_35 hcall_2 hp_39 hlg_40 hlg_41 hcall_3 hp_45 hcall_4 hp_49 hsa_50 hlg_51 hcall_5 hp_55 hcm_56 hgm_57 hcall_6 hp_61
  let rt3 := rt1
  let rt4 := rt3
  let rt6 := rt4
  let rt8 := rt6
  let rt11 := rt8
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt26 := rt24
  let rt27 := rt26
  let rt29 := rt27
  let rt31 := rt29
  let rt35 := rt34
  let rt39 := rt35
  let rt41 := { rt39 with heap := (rt39).heap.push (.slice (res38) (res12) .none) }
  let rt42 := rt41
  let rt47 := rt45
  let rt49 := rt47
  let rt56 := rt54
  let rt59 := rt58
  let rt61 := rt59
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_list_L2327_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt8 rt11 rt13 rt14 rt16 rt18 rt20 rt24 rt26 rt27 rt29 rt31 rt34 rt35 rt39 rt41 rt42 rt45 rt47 rt49 rt51 rt53 rt54 rt56 rt58 rt59 rt61 rt65 arg0 arg1 a5 a9 res10 res12 a15 a17 a19 m21 .null call23 g25 a28 a30 a32 call33 m36 .null res38 sl40 a43 call44 g46 g48 call50 call52 g55 call57 m62 .null call64
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_30 hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_39 (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_45 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_49 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_50) (concrete_loadGlobal_of_read _ _ _ _ hlg_51) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_55 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_56) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_57) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_61

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_quit_L2196_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a2)) →
    (ConcreteCompare 88 (a2) (.str "inline") (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_user_requested_quit" (.bool true)) →
    (ConcreteMethodRead (rt5) (arg0) "set_quit" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (Val.int 1) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt5 rt10 arg0 a2 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hsa_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_quit_L2196_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt10 arg0 a2 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (k_3 : Val) (k_6 : Val) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_run_L2073_code k_3 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a2)) →
    (ConcreteCompare 88 (a2) (.str "inline") (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "error" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "run/restart command is disabled when pdb is running in inline mode.\nUse the command line interface to enable restarting your program\ne.g. \"python -m pdb myscript.py\""])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt9 k_3 k_6 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_run_L2073_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 k_3 k_6 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt16 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val) (arg0 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_unalias_L2602_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "split" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteCompare 88 (call8) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead (rt9) (arg0) "_print_invalid_arg" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg1])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 rt9 rt16 arg1 m2 call4 g6 call8 arg0 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13 hgm_14 hcall_2 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_unalias_L2602_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt16 arg1 m2 .null call4 g6 call8 arg0 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_up_L1979_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "curindex" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "error" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "Oldest frame"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt9 arg0 a2 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_do_up_L1979_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt15 : Rt) (k_4 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val) (g12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_lineinfo_L1660_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "split" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "'"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteCompare 88 (call8) (Val.int 1) (.bool false)) →
    (ConcreteGlobalRead (rt9) f "len" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call4])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteCompare 88 (call14) (Val.int 3) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (k_4) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt5 rt9 rt15 k_4 arg1 m2 call4 g6 call8 g12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13 hlg_14 hcall_2 hp_18 hcm_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  let rt13 := rt10
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_lineinfo_L1660_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt13 rt15 rt16 k_4 arg1 m2 .null call4 g6 call8 g12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_lookupmodule_L2718_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "endswith" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_lookupmodule_L2718_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_print_stack_entry_L2648_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "line_prefix" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_Pdb_print_stack_entry_L2648_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_9 : Val) (k_10 : Val) (mod1 : Val) (arg2 : Val) (arg0 : Val) (a6 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbClient_complete_L3557_code k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "readline" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 (rt2) (arg0) "completion_matches" (a6)) →
    (ConcreteBinOp2 (rt2) 26 (a6) (arg2) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (res7) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt2 k_9 k_10 mod1 arg2 arg0 a6 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hcm_4 hga_5 hbo_6
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbClient_complete_L3557_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 k_9 k_10 mod1 arg2 arg0 a6 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (callkw5 : Val) (a8 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbClient_read_command_L3376_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "read_input" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, .bool false])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (arg0) "state" (a8)) →
    (ConcreteCompare 88 (a8) (.str "dumb") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (callkw5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt6 k_1 arg0 m2 arg1 callkw5 a8 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hcall_0 hp_7 hp_8 hga_9 hcm_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbClient_read_command_L3376_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt7 rt9 k_1 arg0 m2 .null arg1 callkw5 a8 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt20 : Rt) (arg2 : Val) (arg0 : Val) (m3 : Val) (call5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (g15 : Val) (arg1 : Val) (call17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbClient_read_input_L3371_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "multiline_block" (arg2)) →
    (ConcreteMethodRead (rt1) (arg0) "_sigint_raises_keyboard_interrupt" (m3)) →
    (ConcreteExtCall2 ext (m3) ((withSelf (.null) [])) ([]) (rt1) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (call5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "input" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg1])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call17) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt1 rt6 rt9 rt12 rt14 rt18 rt20 arg2 arg0 m3 call5 sm7 sself8 sm10 sself11 call13 g15 arg1 call17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hgm_4 hcall_0 hp_8 hls_9 hls_10 hcall_1 hp_14 hlg_15 hcall_2 hp_19 hcall_3 hp_23
  let rt2 := rt1
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbClient_read_input_L3371_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt6 rt9 rt12 rt14 rt16 rt18 rt20 arg2 arg0 m3 .null call5 sm7 sself8 sm10 sself11 call13 g15 arg1 call17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_9) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (cf2 : Val) (arg3 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer___init___L2924_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[3]? = some arg3) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_owns_sockfile" (arg3) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt4 k_2 cf2 arg3 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsae_5
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer___init___L2924_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_2 cf2 arg3 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_5)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt13 : Rt) (k_1 : Val) (k_2 : Val) (arg2 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (callkw7 : Val) (m10 : Val) (call12 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer__get_input_L3054_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompare 88 (arg2) (.str "pdb") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_send" (m4)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1, arg2])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteMethodRead (rt8) (arg0) "_read_reply" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt8 rt13 k_1 k_2 arg2 arg0 m4 arg1 callkw7 m10 call12 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcm_3 hgm_4 hp_5 hcall_0 hp_9 hgm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer__get_input_L3054_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt8 rt9 rt13 k_1 k_2 arg2 arg0 m4 .null arg1 callkw7 m10 .null call12 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (rt8 : Rt) (rt14 : Rt) (rt15 : Rt) (rt26 : Rt) (rt29 : Rt) (rt30 : Rt) (rt36 : Rt) (rt38 : Rt) (rt43 : Rt) (k_0 : Val) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg4 : Val) (arg5 : Val) (fn3 : Val) (fn6 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (g16 : Val) (a19 : Val) (g20 : Val) (a23 : Val) (arg1 : Val) (callkw25 : Val) (callkw28 : Val) (g31 : Val) (a34 : Val) (call35 : Val) (dv37 : Val) (m40 : Val) (call42 : Val) (kw24 : List String) (kw27 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer__start_signal_listener_L2999_code k_0 k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg4)) } = rt1) →
    (4 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg5)) } = rt2) →
    (5 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt5 with heap := (rt5).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn6 rt7) →
    ((setFuncAttrBody 8 (.ref (rt5).heap.size) (fn6) : RM Unit) (rt7) = .ok () rt8) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "threading" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "Event" (a12)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call13) (rt14) = .ok () rt15) →
    (ConcreteGlobalRead (rt15) f "threading" (g16)) →
    (ConcreteAttrRead2 (rt15) (g16) "Thread" (a19)) →
    (ConcreteGlobalRead (rt15) f "socket" (g20)) →
    (ConcreteAttrRead2 (rt15) (g20) "create_connection" (a23)) →
    (kwNames (k_2) (rt15) = .ok kw24 (rt15)) →
    (ConcreteExtCall2 ext (a23) ((withSelf (.null) [arg1, Val.int 5])) (kw24) (rt15) (rt26) (callkw25)) →
    (rt26.pendingExc = .null) →
    (kwNames (k_3) ({ rt26 with heap := (rt26).heap.push (.list ([callkw25] : List Val).toArray) }) = .ok kw27 ({ rt26 with heap := (rt26).heap.push (.list ([callkw25] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [fn3, .ref (rt26).heap.size, .bool true])) (kw27) ({ rt26 with heap := (rt26).heap.push (.list ([callkw25] : List Val).toArray) }) (rt29) (callkw28)) →
    (rt29.pendingExc = .null) →
    (cellSet (Val.ref (rt1).heap.size) (callkw28) (rt29) = .ok () rt30) →
    (ConcreteGlobalRead (rt30) f "atexit" (g31)) →
    (ConcreteAttrRead2 (rt30) (g31) "register" (a34)) →
    (ConcreteExtCall2 ext (a34) ((withSelf (.null) [fn6])) ([]) (rt30) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (cellGet (Val.ref (rt1).heap.size) (rt36) = .ok dv37 rt38) →
    ((dv37 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt38) (dv37) "start" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [])) ([]) (rt38) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt1 rt2 rt4 rt5 rt7 rt8 rt14 rt15 rt26 rt29 rt30 rt36 rt38 rt43 k_0 k_1 k_2 k_3 arg4 arg5 fn3 fn6 g9 a12 call13 g16 a19 g20 a23 arg1 callkw25 callkw28 g31 a34 call35 dv37 m40 call42 kw24 kw27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hlg_13 hga_14 hcall_0 hp_18 hp_19 hlg_20 hga_21 hlg_22 hga_23 hp_24 hcall_1 hp_28 hp_29 hcall_2 hp_33 hp_34 hlg_35 hga_36 hcall_3 hp_40 hp_41 hp_42 hgm_43 hcall_4 hp_47
  let rt10 := rt8
  let rt11 := rt10
  let rt17 := rt15
  let rt18 := rt17
  let rt21 := rt18
  let rt22 := rt21
  let rt32 := rt30
  let rt33 := rt32
  let rt39 := rt38
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer__start_signal_listener_L2999_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt11 rt14 rt15 rt17 rt18 rt21 rt22 rt26 rt29 rt30 rt32 rt33 rt36 rt38 rt39 rt43 k_0 k_1 k_2 k_3 arg4 arg5 fn3 fn6 g9 a12 call13 g16 a19 g20 a23 arg1 callkw25 callkw28 g31 a34 call35 dv37 m40 .null call42 kw24 kw27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) hp_24 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28 hp_29 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_33 hp_34 (concrete_loadGlobal_of_read _ _ _ _ hlg_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_40 hp_41 hp_42 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_47

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (k_3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (a7 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_cmdloop_L3124_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "preloop" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ((arg1 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt5) (arg0) "intro" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt5) (.none) true) →
    (ConcreteMethodRead (rt5) (arg0) "postloop" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt5) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt5 rt16 k_3 arg0 m2 call4 arg1 a7 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 htr_9 hp_10 htr_11 hgm_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_cmdloop_L3124_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt11 rt12 rt16 k_3 arg0 m2 .null call4 arg1 a7 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (cf2 : Val) (arg0 : Val) (g4 : Val) (dv6 : Val) (sup8 : Val) (sa10 : Val) (arg1 : Val) (call12 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_do_alias_L3192_code)) →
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
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "_command_name_cache" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteGlobalRead (rt3) f "super" (g4)) →
    (cellGet (cf2) (rt3) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g4) ((if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else [])) ([]) (rt7) (rt9) (sup8)) →
    (ConcreteAttrRead2 (rt9) (sup8) "do_alias" (sa10)) →
    (ConcreteExtCall2 ext (sa10) ((withSelf (.null) [arg1])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt3 rt7 rt9 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_do_alias_L3192_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt9 rt11 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (cf2 : Val) (arg0 : Val) (g4 : Val) (dv6 : Val) (sup8 : Val) (sa10 : Val) (arg1 : Val) (call12 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_do_debug_L3186_code)) →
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
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "_command_name_cache" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteGlobalRead (rt3) f "super" (g4)) →
    (cellGet (cf2) (rt3) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g4) ((if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else [])) ([]) (rt7) (rt9) (sup8)) →
    (ConcreteAttrRead2 (rt9) (sup8) "do_debug" (sa10)) →
    (ConcreteExtCall2 ext (sa10) ((withSelf (.null) [arg1])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt3 rt7 rt9 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_do_debug_L3186_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt9 rt11 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (cf2 : Val) (arg0 : Val) (g4 : Val) (dv6 : Val) (sup8 : Val) (sa10 : Val) (arg1 : Val) (call12 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_do_unalias_L3197_code)) →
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
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt3) (arg0) "_command_name_cache" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteGlobalRead (rt3) f "super" (g4)) →
    (cellGet (cf2) (rt3) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g4) ((if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else [])) ([]) (rt7) (rt9) (sup8)) →
    (ConcreteAttrRead2 (rt9) (sup8) "do_unalias" (sa10)) →
    (ConcreteExtCall2 ext (sa10) ((withSelf (.null) [arg1])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt3 rt7 rt9 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hlg_6 hp_7 hp_8 hcall_0 hga_10 hcall_1 hp_14
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__PdbServer_do_unalias_L3197_wp.2) P (concreteOMExt2 P ext) f rt rt3 rt5 rt7 rt9 rt11 rt13 cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt23 : Rt) (rt25 : Rt) (rt32 : Rt) (rt40 : Rt) (rt49 : Rt) (k_1 : Val) (k_7 : Val) (g1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (arg1 : Val) (call7 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (m20 : Val) (call22 : Val) (call24 : Val) (arg5 : Val) (g28 : Val) (arg6 : Val) (callkw31 : Val) (g33 : Val) (a36 : Val) (a38 : Val) (call39 : Val) (g41 : Val) (a44 : Val) (m46 : Val) (call48 : Val) (kw30 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__connect_L3605_code k_1 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "closing" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "create_connection" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt18) (call17) "makefile" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.str "rwb"])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteTruthy (rt25) (arg5) false) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt25) f "_PdbServer" (g28)) →
    (((call22 : Val) == Val.null) = false) →
    (kwNames (k_1) (rt25) = .ok kw30 (rt25)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [call22, .none, arg6])) (kw30) (rt25) (rt32) (callkw31)) →
    (rt32.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt32) f "weakref" (g33)) →
    (ConcreteAttrRead2 (rt32) (g33) "finalize" (a36)) →
    (ConcreteAttrRead2 (rt32) (call22) "close" (a38)) →
    (ConcreteExtCall2 ext (a36) ((withSelf (.null) [callkw31, a38])) ([]) (rt32) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (ConcreteGlobalRead (rt40) f "Pdb" (g41)) →
    (ConcreteAttrRead2 (rt40) (g41) "_last_pdb_instance" (a44)) →
    ((a44 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt40) (callkw31) "error" (m46)) →
    (ConcreteExtCall2 ext (m46) ((withSelf (.null) [.str "Another PDB instance is already attached."])) ([]) (rt40) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 56) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt8 rt10 rt13 rt16 rt18 rt23 rt25 rt32 rt40 rt49 k_1 k_7 g1 g3 a6 arg0 arg1 call7 call9 sm11 sself12 sm14 sself15 call17 m20 call22 call24 arg5 g28 arg6 callkw31 g33 a36 a38 call39 g41 a44 m46 call48 kw30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hga_6 hcall_0 hp_10 hcall_1 hp_14 hls_15 hls_16 hcall_2 hp_20 hp_21 hgm_22 hcall_3 hp_26 hp_27 hcall_4 hp_31 htr_32 hp_33 hlg_34 hp_35 hp_36 hcall_5 hp_40 hp_41 hlg_42 hga_43 hga_44 hcall_6 hp_48 hlg_49 hga_50 hp_51 hgm_52 hcall_7 hp_56
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt19 := rt18
  let rt27 := rt25
  let rt29 := rt27
  let rt34 := rt32
  let rt35 := rt34
  let rt37 := rt35
  let rt42 := rt40
  let rt43 := rt42
  let rt45 := rt43
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py__connect_L3605_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt13 rt16 rt18 rt19 rt23 rt25 rt27 rt29 rt32 rt34 rt35 rt37 rt40 rt42 rt43 rt45 rt49 k_1 k_7 g1 g3 a6 arg0 arg1 call7 call9 sm11 sself12 sm14 sself15 call17 m20 .null call22 call24 arg5 g28 arg6 callkw31 g33 a36 a38 call39 g41 a44 m46 .null call48 kw30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) hp_33 (concrete_loadGlobal_of_read _ _ _ _ hlg_34) hp_35 hp_36 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 hp_41 (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) hp_51 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_56

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_11 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_attach_L3647_code k_2 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "ExitStack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 k_2 k_11 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_attach_L3647_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_11 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (k_8 : Val) (k_13 : Val) (k_15 : Val) (k_16 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_main_L3838_code k_5 k_8 k_13 k_15 k_16)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "parse_args" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 k_5 k_8 k_13 k_15 k_16 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_main_L3838_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 k_8 k_13 k_15 k_16 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_9 : Val) (k_12 : Val) (k_16 : Val) (k_19 : Val) (k_20 : Val) (k_24 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_parse_args_L3778_code k_2 k_9 k_12 k_16 k_19 k_20 k_24)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "argparse" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt2 k_2 k_9 k_12 k_16 k_19 k_20 k_24 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pdb_py_parse_args_L3778_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_2 k_9 k_12 k_16 k_19 k_20 k_24 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pickle_py__Unframer__chunked_file_read_L310_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "min" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_MIN_READ_BUF_SIZE" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "file_read" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [call5])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 18 (call5) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt6 rt11 g1 arg1 g3 call5 arg0 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hcm_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt7 := rt6
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pickle_py__Unframer__chunked_file_read_L310_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt12 g1 arg1 g3 call5 arg0 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt21 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (g10 : Val) (call12 : Val) (g16 : Val) (a19 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22as.w22as_Lib_pickle_py__Unframer_load_frame_L319_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "current_frame" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_chunked_file_read" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "len" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteCompare 18 (call12) (arg1) (.bool false)) →
    (ConcreteGlobalRead (rt13) f "io" (g16)) →
    (ConcreteAttrRead2 (rt13) (g16) "BytesIO" (a19)) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [call8])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "current_frame" (call20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt9 rt13 rt21 rt22 arg0 a2 m6 arg1 call8 g10 call12 g16 a19 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hgm_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 hcm_15 hlg_16 hga_17 hcall_2 hp_21 hsa_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt11 := rt9
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22as.w22as_Lib_pickle_py__Unframer_load_frame_L319_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt11 rt13 rt14 rt17 rt18 rt21 rt22 arg0 a2 m6 .null arg1 call8 g10 call12 g16 a19 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt14 : Rt) (rt15 : Rt) (rt20 : Rt) (rt25 : Rt) (rt27 : Rt) (rt29 : Rt) (rt33 : Rt) (rt34 : Rt) (rt37 : Rt) (rt38 : Rt) (rt41 : Rt) (arg2 : Val) (g3 : Val) (arg4 : Val) (arg0 : Val) (arg1 : Val) (a7 : Val) (g9 : Val) (a12 : Val) (call13 : Val) (a17 : Val) (a19 : Val) (a22 : Val) (a24 : Val) (mp26 : Val) (g30 : Val) (call32 : Val) (cmp36 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler___init___L436_code)) →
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
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteCompare 18 (arg2) (Val.int 0) (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "HIGHEST_PROTOCOL" (g3)) →
    (2 < f.fast.size) →
    ((arg4 : Val) = Val.none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "_buffer_callback" (arg4)) →
    (ConcreteAttrRead2 (rt5) (arg1) "write" (a7)) →
    (ConcreteAttrWrite (rt5) (rt8) (arg0) "_file_write" (a7)) →
    (ConcreteGlobalRead (rt8) f "_Framer" (g9)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_file_write" (a12)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a12])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "framer" (call13)) →
    (ConcreteAttrRead2 (rt15) (arg0) "framer" (a17)) →
    (ConcreteAttrRead2 (rt15) (a17) "write" (a19)) →
    (ConcreteAttrWrite (rt15) (rt20) (arg0) "write" (a19)) →
    (ConcreteAttrRead2 (rt20) (arg0) "framer" (a22)) →
    (ConcreteAttrRead2 (rt20) (a22) "write_large_bytes" (a24)) →
    (ConcreteAttrWrite (rt20) (rt25) (arg0) "_write_large_bytes" (a24)) →
    (mkDict (rt25) = .ok mp26 rt27) →
    (ConcreteAttrWrite (rt27) (rt29) (arg0) "memo" (mp26)) →
    (ConcreteGlobalRead (rt29) f "int" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [g3])) ([]) (rt29) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "proto" (call32)) →
    (ConcreteCompare 172 (g3) (Val.int 1) (cmp36)) →
    (ConcreteAttrWrite (rt34) (rt37) (arg0) "bin" (cmp36)) →
    (ConcreteAttrWrite (rt37) (rt38) (arg0) "fast" (Val.int 0)) →
    (ConcreteTruthy (rt38) (arg3) false) →
    (ConcreteAttrWrite (rt38) (rt41) (arg0) "fix_imports" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt5 rt8 rt14 rt15 rt20 rt25 rt27 rt29 rt33 rt34 rt37 rt38 rt41 arg2 g3 arg4 arg0 arg1 a7 g9 a12 call13 a17 a19 a22 a24 mp26 g30 call32 cmp36 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hcm_6 hlg_7 hp_8 hp_9 hsa_10 hga_11 hsa_12 hlg_13 hga_14 hcall_0 hp_18 hsa_19 hga_20 hga_21 hsa_22 hga_23 hga_24 hsa_25 hp_26 hsa_28 hlg_29 hcall_1 hp_33 hsa_34 hcm_35 hsa_36 hsa_37 htr_38 hsa_39
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt20
  let rt23 := rt21
  let rt28 := rt27
  let rt31 := rt29
  let rt35 := rt34
  let rt40 := rt38
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler___init___L436_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt6 rt8 rt10 rt11 rt14 rt15 rt16 rt18 rt20 rt21 rt23 rt25 rt27 rt28 rt29 rt31 rt33 rt34 rt35 rt37 rt38 rt40 rt41 arg2 g3 arg4 arg0 arg1 a7 g9 a12 call13 a17 a19 a22 a24 mp26 g30 call32 cmp36 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) hp_26 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_33 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_39)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt19 : Rt) (rt26 : Rt) (rt30 : Rt) (arg0 : Val) (a2 : Val) (m6 : Val) (g8 : Val) (g10 : Val) (arg1 : Val) (call12 : Val) (res14 : Val) (res16 : Val) (call18 : Val) (m21 : Val) (g23 : Val) (arg2 : Val) (call25 : Val) (res27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler__save_toplevel_by_name_L1229_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proto" (a2)) →
    (ConcreteCompare 188 (a2) (Val.int 3) (.bool true)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "GLOBAL" (g8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1, .str "utf-8"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteBinOp2 (rt13) 0 (g8) (call12) (res14)) →
    (ConcreteBinOp2 (rt13) 0 (res14) (.bytes [10]) (res16)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [res16])) ([]) (rt13) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (arg0) "write" (m21)) →
    (ConcreteGlobalRead (rt19) f "bytes" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg2, .str "utf-8"])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteBinOp2 (rt26) 0 (call25) (.bytes [10]) (res27)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [res27])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt13 rt19 rt26 rt30 arg0 a2 m6 g8 g10 arg1 call12 res14 res16 call18 m21 g23 arg2 call25 res27 call29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hcm_4 hp_5 hgm_6 hlg_7 hlg_8 hcall_0 hp_12 hbo_13 hbo_14 hcall_1 hp_18 hgm_19 hlg_20 hcall_2 hp_24 hbo_25 hcall_3 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt5
  let rt11 := rt9
  let rt15 := rt13
  let rt17 := rt15
  let rt20 := rt19
  let rt24 := rt20
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler__save_toplevel_by_name_L1229_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt24 rt26 rt28 rt30 arg0 a2 m6 .null g8 g10 arg1 call12 res14 res16 call18 m21 .null g23 arg2 call25 res27 call29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt19 : Rt) (rt26 : Rt) (rt33 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a8 : Val) (a12 : Val) (m16 : Val) (arg1 : Val) (call18 : Val) (m21 : Val) (g23 : Val) (call25 : Val) (a28 : Val) (m30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_dump_L503_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "_file_write"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteAttrRead2 (rt4) (arg0) "proto" (a8)) →
    (ConcreteCompare 188 (a8) (Val.int 2) (.bool false)) →
    (ConcreteAttrRead2 (rt4) (arg0) "proto" (a12)) →
    (ConcreteCompare 188 (a12) (Val.int 4) (.bool false)) →
    (ConcreteMethodRead (rt4) (arg0) "save" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [arg1])) ([]) (rt4) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (arg0) "write" (m21)) →
    (ConcreteGlobalRead (rt19) f "STOP" (g23)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [g23])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteAttrRead2 (rt26) (arg0) "framer" (a28)) →
    (ConcreteMethodRead (rt26) (a28) "end_framing" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt4 rt19 rt26 rt33 g1 arg0 call3 a8 a12 m16 arg1 call18 m21 g23 call25 a28 m30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 htr_7 hga_8 hcm_9 hga_10 hcm_11 hgm_12 hcall_1 hp_16 hgm_17 hlg_18 hcall_2 hp_22 hga_23 hgm_24 hcall_3 hp_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt20 := rt19
  let rt24 := rt20
  let rt27 := rt26
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_dump_L503_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt11 rt13 rt15 rt19 rt20 rt24 rt26 rt27 rt29 rt33 g1 arg0 call3 a8 a12 m16 .null arg1 call18 m21 .null g23 call25 a28 m30 .null call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (arg2 : Val) (m11 : Val) (arg1 : Val) (call13 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_L562_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "framer" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "commit_frame" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (arg2) true) →
    (ConcreteMethodRead (rt7) (arg0) "persistent_id" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call13 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt14) (arg0) "save_pers" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [call13])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt7 rt14 rt19 arg0 a2 m4 call6 arg2 m11 arg1 call13 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 hp_15 hp_16 hgm_17 hcall_2 hp_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_L562_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt14 rt15 rt19 arg0 a2 m4 .null call6 arg2 m11 .null arg1 call13 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (a2 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_bytearray_L896_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proto" (a2)) →
    (ConcreteCompare 18 (a2) (Val.int 5) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_save_bytearray_no_memo" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (arg0) "memoize" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt9 rt14 k_1 k_2 arg0 a2 m6 arg1 call8 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hgm_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_bytearray_L896_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt14 k_1 k_2 arg0 a2 m6 .null arg1 call8 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (a2 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_bytes_L874_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proto" (a2)) →
    (ConcreteCompare 18 (a2) (Val.int 3) (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_save_bytes_no_memo" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (arg0) "memoize" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt9 rt14 k_1 k_3 arg0 a2 m6 arg1 call8 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hgm_4 hcall_0 hp_8 hgm_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_bytes_L874_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt14 k_1 k_3 arg0 a2 m6 .null arg1 call8 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt20 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m10 : Val) (g12 : Val) (g14 : Val) (arg1 : Val) (call16 : Val) (callkw19 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_frozenset_L1137_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "save" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (a4)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proto" (a6)) →
    (ConcreteCompare 18 (a6) (Val.int 4) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "save_reduce" (m10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "frozenset" (g12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (kwNames (k_1) ({ rt17 with heap := (rt17).heap.push (.tuple ([call16] : List Val).toArray) }) = .ok kw18 ({ rt17 with heap := (rt17).heap.push (.tuple ([call16] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [g12, .ref (rt17).heap.size, arg1])) (kw18) ({ rt17 with heap := (rt17).heap.push (.tuple ([call16] : List Val).toArray) }) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt17 rt20 k_1 arg0 a2 a4 a6 m10 g12 g14 arg1 call16 callkw19 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hp_5 hga_6 hcm_7 hgm_8 hlg_9 hlg_10 hcall_0 hp_14 hp_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt9
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_frozenset_L1137_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt13 rt15 rt17 rt20 k_1 arg0 a2 a4 a6 m10 .null g12 g14 arg1 call16 callkw19 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt21 : Rt) (rt26 : Rt) (rt30 : Rt) (rt35 : Rt) (arg0 : Val) (a2 : Val) (arg2 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (a10 : Val) (a14 : Val) (m18 : Val) (call20 : Val) (m23 : Val) (call25 : Val) (g27 : Val) (call29 : Val) (m32 : Val) (call34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_global_L1164_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (a2)) →
    (3 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (.str ".__") false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "whichmodule" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteAttrRead2 (rt8) (arg0) "proto" (a10)) →
    (ConcreteCompare 188 (a10) (Val.int 2) (.bool false)) →
    (ConcreteAttrRead2 (rt8) (arg0) "proto" (a14)) →
    (ConcreteCompare 188 (a14) (Val.int 4) (.bool true)) →
    (ConcreteMethodRead (rt8) (arg0) "save" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [call7])) ([]) (rt8) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteMethodRead (rt21) (arg0) "save" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg2])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteGlobalRead (rt26) f "STACK_GLOBAL" (g27)) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [g27])) ([]) (rt26) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "memoize" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [arg1])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 48) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt8 rt21 rt26 rt30 rt35 arg0 a2 arg2 g5 arg1 call7 a10 a14 m18 call20 m23 call25 g27 call29 m32 call34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hp_5 hct_6 hlg_7 hcall_0 hp_11 hp_12 hga_13 hcm_14 hga_15 hcm_16 hgm_17 hcall_1 hp_21 hgm_22 hcall_2 hp_26 hlg_27 hcall_3 hp_31 hgm_32 hcall_4 hp_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt8
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt22 := rt21
  let rt28 := rt26
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_global_L1164_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt9 rt11 rt13 rt15 rt17 rt21 rt22 rt26 rt28 rt30 rt31 rt35 arg0 a2 arg2 g5 arg1 call7 a10 a14 m18 .null call20 m23 .null call25 g27 call29 m32 .null call34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 hp_5 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt22 : Rt) (rt32 : Rt) (rt34 : Rt) (rt38 : Rt) (k_15 : Val) (k_19 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (g7 : Val) (arg2 : Val) (g9 : Val) (call11 : Val) (arg0 : Val) (a16 : Val) (a18 : Val) (g19 : Val) (call21 : Val) (a24 : Val) (a28 : Val) (call31 : Val) (call33 : Val) (g35 : Val) (call37 : Val) (arg7 : Val) (arg4 : Val) (arg5 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_reduce_L652_code k_15 k_19)) →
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
    (f.fast[7]? = some arg7) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "callable" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteGlobalRead (rt4) f "isinstance" (g7)) →
    (ConcreteGlobalRead (rt4) f "tuple" (g9)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg2, g9])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) true) →
    (ConcreteAttrRead2 (rt12) (arg0) "save" (a16)) →
    (8 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (arg0) "write" (a18)) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "getattr" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg1, .str "__name__", .str ""])) ([]) (rt12) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteAttrRead2 (rt22) (arg0) "proto" (a24)) →
    (ConcreteCompare 188 (a24) (Val.int 2) (.bool false)) →
    (ConcreteAttrRead2 (rt22) (arg0) "proto" (a28)) →
    (ConcreteCompare 188 (a28) (Val.int 2) (.bool false)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [arg1])) ([]) (rt22) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [arg2])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteGlobalRead (rt34) f "REDUCE" (g35)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [g35])) ([]) (rt34) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    ((arg7 : Val) = Val.none) →
    ((arg4 : Val) = Val.none) →
    ((arg5 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 62) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt4 rt12 rt22 rt32 rt34 rt38 k_15 k_19 g1 arg1 call3 g7 arg2 g9 call11 arg0 a16 a18 g19 call21 a24 a28 call31 call33 g35 call37 arg7 arg4 arg5 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hcall_0 hp_11 htr_12 hlg_13 hlg_14 hcall_1 hp_18 htr_19 hga_20 hp_21 hga_22 hp_23 hlg_24 hcall_2 hp_28 hp_29 hga_30 hcm_31 hga_32 hcm_33 hcall_3 hp_37 hcall_4 hp_41 hlg_42 hcall_5 hp_46 hp_47 hp_48 hp_49 hp_50
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt17 := rt15
  let rt20 := rt17
  let rt23 := rt22
  let rt25 := rt23
  let rt27 := rt25
  let rt29 := rt27
  let rt36 := rt34
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_reduce_L652_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt20 rt22 rt23 rt25 rt27 rt29 rt32 rt34 rt36 rt38 k_15 k_19 g1 arg1 call3 g7 arg2 g9 call11 arg0 a16 a18 g19 call21 a24 a28 call31 call33 g35 call37 arg7 arg4 arg5 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 hp_29 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_33) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_41 (concrete_loadGlobal_of_read _ _ _ _ hlg_42) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_46 hp_47 hp_48 hp_49 hp_50

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt20 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m10 : Val) (g12 : Val) (g14 : Val) (arg1 : Val) (call16 : Val) (callkw19 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_set_L1115_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "save" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (a4)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "proto" (a6)) →
    (ConcreteCompare 18 (a6) (Val.int 4) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "save_reduce" (m10)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "set" (g12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (kwNames (k_1) ({ rt17 with heap := (rt17).heap.push (.tuple ([call16] : List Val).toArray) }) = .ok kw18 ({ rt17 with heap := (rt17).heap.push (.tuple ([call16] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [g12, .ref (rt17).heap.size, arg1])) (kw18) ({ rt17 with heap := (rt17).heap.push (.tuple ([call16] : List Val).toArray) }) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt17 rt20 k_1 arg0 a2 a4 a6 m10 g12 g14 arg1 call16 callkw19 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hp_5 hga_6 hcm_7 hgm_8 hlg_9 hlg_10 hcall_0 hp_14 hp_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt13 := rt9
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_set_L1115_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt13 rt15 rt17 rt20 k_1 arg0 a2 a4 a6 m10 .null g12 g14 arg1 call16 callkw19 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt28 : Rt) (rt34 : Rt) (rt39 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (call12 : Val) (a17 : Val) (m21 : Val) (g23 : Val) (g25 : Val) (call27 : Val) (res29 : Val) (res31 : Val) (call33 : Val) (m36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_str_L936_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bin" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "encode" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "utf-8", .str "surrogatepass"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "len" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 58 (call12) (Val.int 255) (.bool true)) →
    (ConcreteAttrRead2 (rt13) (arg0) "proto" (a17)) →
    (ConcreteCompare 188 (a17) (Val.int 4) (.bool true)) →
    (ConcreteMethodRead (rt13) (arg0) "write" (m21)) →
    (ConcreteGlobalRead (rt13) f "SHORT_BINUNICODE" (g23)) →
    (ConcreteGlobalRead (rt13) f "pack" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [.str "<B", call12])) ([]) (rt13) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteBinOp2 (rt28) 0 (g23) (call27) (res29)) →
    (ConcreteBinOp2 (rt28) 0 (res29) (call8) (res31)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [res31])) ([]) (rt28) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteMethodRead (rt34) (arg0) "memoize" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [arg1])) ([]) (rt34) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt9 rt13 rt28 rt34 rt39 arg0 a2 arg1 m6 call8 g10 call12 a17 m21 g23 g25 call27 res29 res31 call33 m36 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hgm_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14 hp_15 hcm_16 hga_17 hcm_18 hgm_19 hlg_20 hlg_21 hcall_2 hp_25 hbo_26 hbo_27 hcall_3 hp_31 hgm_32 hcall_4 hp_36
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt11 := rt9
  let rt14 := rt13
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt20
  let rt26 := rt24
  let rt30 := rt28
  let rt32 := rt30
  let rt35 := rt34
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Pickler_save_str_L936_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt11 rt13 rt14 rt16 rt18 rt20 rt24 rt26 rt28 rt30 rt32 rt34 rt35 rt39 arg0 a2 arg1 m6 .null call8 g10 call12 a17 m21 .null g23 g25 call27 res29 res31 call33 m36 .null call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler__decode_string_L1455_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "encoding" (a2)) →
    (ConcreteCompare 88 (a2) (.str "bytes") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (arg1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P f rt arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler__decode_string_L1455_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt29 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (arg2 : Val) (call5 : Val) (arg0 : Val) (a8 : Val) (g11 : Val) (callkw14 : Val) (a17 : Val) (g20 : Val) (g22 : Val) (a25 : Val) (res26 : Val) (call28 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_find_class_L1709_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "audit" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "pickle.find_class", arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "proto" (a8)) →
    (ConcreteCompare 18 (a8) (Val.int 3) (.bool false)) →
    (ConcreteGlobalRead (rt6) f "__import__" (g11)) →
    (kwNames (k_1) (rt6) = .ok kw13 (rt6)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1, Val.int 0])) (kw13) (rt6) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "proto" (a17)) →
    (ConcreteCompare 188 (a17) (Val.int 4) (.bool false)) →
    (ConcreteGlobalRead (rt15) f "getattr" (g20)) →
    (ConcreteGlobalRead (rt15) f "sys" (g22)) →
    (ConcreteAttrRead2 (rt15) (g22) "modules" (a25)) →
    (ConcreteBinOp2 (rt15) 26 (a25) (arg1) (res26)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [res26, arg2])) ([]) (rt15) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt6 rt15 rt29 k_1 g1 a4 arg1 arg2 call5 arg0 a8 g11 callkw14 a17 g20 g22 a25 res26 call28 kw13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hga_9 hcm_10 hlg_11 hp_12 hcall_1 hp_16 hga_17 hcm_18 hlg_19 hlg_20 hga_21 hbo_22 hcall_2 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt18
  let rt23 := rt21
  let rt24 := rt23
  let rt27 := rt24
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_find_class_L1709_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt12 rt15 rt16 rt18 rt21 rt23 rt24 rt27 rt29 k_1 g1 a4 arg1 arg2 call5 arg0 a8 g11 callkw14 a17 g20 g22 a25 res26 call28 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_binbytes8_L1511_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "unpack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_binbytes8_L1511_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_binbytes_L1483_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "unpack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_binbytes_L1483_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt16 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (res6 : Val) (a11 : Val) (res12 : Val) (a15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_binput_L1784_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "read" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [Val.int 1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteBinOp2 (rt5) 26 (call4) (Val.int 0) (res6)) →
    (1 < f.fast.size) →
    (ConcreteCompare 18 (res6) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 (rt5) (arg0) "stack" (a11)) →
    (ConcreteBinOp2 (rt5) 26 (a11) (.int (-1)) (res12)) →
    (ConcreteAttrRead2 (rt5) (arg0) "memo" (a15)) →
    (ConcreteSetItem (rt5) (rt16) (a15) (res6) (res12)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt5 rt16 arg0 m2 call4 res6 a11 res12 a15 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hbo_6 hp_7 hcm_8 hga_9 hbo_10 hga_11 hsi_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt10 := rt8
  let rt13 := rt10
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_binput_L1784_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt10 rt13 rt14 rt16 arg0 m2 .null call4 res6 a11 res12 a15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_12)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt15 : Rt) (rt19 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (res8 : Val) (g10 : Val) (g12 : Val) (call14 : Val) (g16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_build_L1854_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stack" (a2)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "pop" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt7) 26 (a2) (.int (-1)) (res8)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "getattr" (g10)) →
    (ConcreteGlobalRead (rt7) f "_NoValue" (g12)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [res8, .str "__setstate__", g12])) ([]) (rt7) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "_NoValue" (g16)) →
    (((((if pyIs (rt15) (call14) (g16) then 1 else 0) ^^^ 1) != 0)) = true) →
    (ConcreteExtCall2 ext (call14) ((withSelf (.null) [call6])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt7 rt15 rt19 arg0 a2 m4 call6 res8 g10 g12 call14 g16 call18 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hbo_9 hp_10 hlg_11 hlg_12 hcall_1 hp_16 hp_17 hlg_18 hp_19 hcall_2 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := rt11
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_build_L1854_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 rt13 rt15 rt17 rt19 arg0 a2 m4 .null call6 res8 g10 g12 call14 g16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_bytearray8_L1519_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "unpack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_bytearray8_L1519_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt14 : Rt) (rt16 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (m7 : Val) (call9 : Val) (sl11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_float_L1447_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "append" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "float" (g4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGetItem ({ rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) }) (call9) (.ref (rt10).heap.size) (sl11)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [sl11])) ([]) ({ rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt10 rt14 rt16 arg0 m2 g4 m7 call9 sl11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hgm_3 hcall_0 hp_7 hgi_8 hcall_1 hp_12 hcall_2 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  let rt12 := { rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) }
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_float_L1447_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 arg0 m2 .null g4 m7 .null call9 sl11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_frame_L1369_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "unpack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_frame_L1369_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt20 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (sl8 : Val) (call10 : Val) (m13 : Val) (a16 : Val) (res17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_get_L1750_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGetItem ({ rt7 with heap := (rt7).heap.push (.slice (.none) (.int (-1)) .none) }) (call6) (.ref (rt7).heap.size) (sl8)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [sl8])) ([]) ({ rt7 with heap := (rt7).heap.push (.slice (.none) (.int (-1)) .none) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt11) (arg0) "append" (m13)) →
    (ConcreteAttrRead2 (rt11) (arg0) "memo" (a16)) →
    (ConcreteBinOp2 (rt11) 26 (a16) (call10) (res17)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [res17])) ([]) (rt11) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt7 rt11 rt20 g1 arg0 m4 call6 sl8 call10 m13 a16 res17 call19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hgi_7 hcall_1 hp_11 hp_12 hgm_13 hga_14 hbo_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := { rt7 with heap := (rt7).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt12 := rt11
  let rt15 := rt12
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_get_L1750_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt12 rt15 rt18 rt20 g1 arg0 m4 .null call6 sl8 call10 m13 .null a16 res17 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt17 : Rt) (rt24 : Rt) (rt29 : Rt) (rt37 : Rt) (rt39 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (sl6 : Val) (m9 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (sl18 : Val) (m21 : Val) (call23 : Val) (m26 : Val) (call28 : Val) (m31 : Val) (m34 : Val) (call36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_inst_L1635_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGetItem ({ rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }) (call4) (.ref (rt5).heap.size) (sl6)) →
    (ConcreteMethodRead ({ rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }) (sl6) "decode" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "ascii"])) ([]) ({ rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt12) (arg0) "readline" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteGetItem ({ rt17 with heap := (rt17).heap.push (.slice (.none) (.int (-1)) .none) }) (call16) (.ref (rt17).heap.size) (sl18)) →
    (ConcreteMethodRead ({ rt17 with heap := (rt17).heap.push (.slice (.none) (.int (-1)) .none) }) (sl18) "decode" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str "ascii"])) ([]) ({ rt17 with heap := (rt17).heap.push (.slice (.none) (.int (-1)) .none) }) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt24) (arg0) "find_class" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [call11, call23])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt29) (arg0) "_instantiate" (m31)) →
    (ConcreteMethodRead (rt29) (arg0) "pop_mark" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [])) ([]) (rt29) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall2 ext (m31) ((withSelf (.null) [call28, call36])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt5 rt12 rt17 rt24 rt29 rt37 rt39 arg0 m2 call4 sl6 m9 call11 m14 call16 sl18 m21 call23 m26 call28 m31 m34 call36 call38 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgi_6 hgm_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17 hgi_18 hgm_19 hcall_3 hp_23 hp_24 hgm_25 hcall_4 hp_29 hp_30 hgm_31 hgm_32 hcall_5 hp_36 hcall_6 hp_40
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := { rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt8 := rt7
  let rt13 := rt12
  let rt19 := { rt17 with heap := (rt17).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt20 := rt19
  let rt25 := rt24
  let rt30 := rt29
  let rt33 := rt30
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_inst_L1635_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt13 rt17 rt19 rt20 rt24 rt25 rt29 rt30 rt33 rt37 rt39 arg0 m2 .null call4 sl6 m9 .null call11 m14 .null call16 sl18 m21 .null call23 m26 .null call28 m31 .null m34 .null call36 call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29 hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_36 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_40

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_long_binput_L1791_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "unpack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_long_binput_L1791_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_newobj_L1649_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "stack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_newobj_L1649_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_newobj_ex_L1656_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "stack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_newobj_ex_L1656_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt20 : Rt) (rt22 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (sl6 : Val) (m9 : Val) (call11 : Val) (m14 : Val) (m17 : Val) (call19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_persid_L1376_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGetItem ({ rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }) (call4) (.ref (rt5).heap.size) (sl6)) →
    (ConcreteMethodRead ({ rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }) (sl6) "decode" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "ascii"])) ([]) ({ rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt12) (arg0) "append" (m14)) →
    (ConcreteMethodRead (rt12) (arg0) "persistent_load" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [call11])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt5 rt12 rt20 rt22 arg0 m2 call4 sl6 m9 call11 m14 m17 call19 call21 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgi_6 hgm_7 hcall_1 hp_11 hp_12 hgm_13 hgm_14 hcall_2 hp_18 hcall_3 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := { rt5 with heap := (rt5).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt8 := rt7
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_persid_L1376_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt12 rt13 rt16 rt20 rt22 arg0 m2 .null call4 sl6 m9 .null call11 m14 .null m17 .null call19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_22

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt20 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (sl8 : Val) (call10 : Val) (a15 : Val) (res16 : Val) (a19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_put_L1777_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGetItem ({ rt7 with heap := (rt7).heap.push (.slice (.none) (.int (-1)) .none) }) (call6) (.ref (rt7).heap.size) (sl8)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [sl8])) ([]) ({ rt7 with heap := (rt7).heap.push (.slice (.none) (.int (-1)) .none) }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 18 (call10) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 (rt11) (arg0) "stack" (a15)) →
    (ConcreteBinOp2 (rt11) 26 (a15) (.int (-1)) (res16)) →
    (ConcreteAttrRead2 (rt11) (arg0) "memo" (a19)) →
    (ConcreteSetItem (rt11) (rt20) (a19) (call10) (res16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt7 rt11 rt20 g1 arg0 m4 call6 sl8 call10 a15 res16 a19 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hgi_7 hcall_1 hp_11 hp_12 hcm_13 hga_14 hbo_15 hga_16 hsi_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := { rt7 with heap := (rt7).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt14
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py__Unpickler_load_put_L1777_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt12 rt14 rt17 rt18 rt20 g1 arg0 m4 .null call6 sl8 call10 a15 res16 a19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_17)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt16 : Rt) (rt26 : Rt) (k_7 : Val) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (arg0 : Val) (call8 : Val) (g12 : Val) (callkw15 : Val) (g17 : Val) (a20 : Val) (res21 : Val) (g23 : Val) (call25 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py_whichmodule_L336_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "split" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "getattr" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg0, .str "__module__", .none])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteContains (rt9) (call4) (.str "<locals>") false) →
    ((call8 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt9) f "__import__" (g12)) →
    (kwNames (k_7) (rt9) = .ok kw14 (rt9)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call8, Val.int 0])) (kw14) (rt9) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "sys" (g17)) →
    (ConcreteAttrRead2 (rt16) (g17) "modules" (a20)) →
    (ConcreteBinOp2 (rt16) 26 (a20) (call8) (res21)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "_getattribute" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [res21, call4])) ([]) (rt16) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (((((if pyIs (rt26) (call25) (arg0) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (call8) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt5 rt9 rt16 rt26 k_7 arg1 m2 call4 g6 arg0 call8 g12 callkw15 g17 a20 res21 g23 call25 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hp_13 hct_14 hp_15 hlg_16 hp_17 hcall_2 hp_21 hlg_22 hga_23 hbo_24 hp_25 hlg_26 hcall_3 hp_30 hp_31
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt11 := rt9
  let rt13 := rt11
  let rt18 := rt16
  let rt19 := rt18
  let rt22 := rt19
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickle_py_whichmodule_L336_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt16 rt18 rt19 rt22 rt24 rt26 k_7 arg1 m2 .null call4 g6 arg0 call8 g12 callkw15 g17 a20 res21 g23 call25 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_14) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_6 : Val) (k_10 : Val) (k_15 : Val) (k_19 : Val) (k_27 : Val) (k_31 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickletools_py__main_L2888_code k_2 k_6 k_10 k_15 k_19 k_27 k_31)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "argparse" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt2 k_2 k_6 k_10 k_15 k_19 k_27 k_31 ev1 h0 hc hip hst hown hrec hexc hime_0
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickletools_py__main_L2888_wp.1) P (concreteOMExt2 P ext) f rt rt2 k_2 k_6 k_10 k_15 k_19 k_27 k_31 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr))

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_5 : Val) (k_17 : Val) (k_21 : Val) (k_22 : Val) (k_23 : Val) (arg2 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickletools_py_dis_L2423_code k_2 k_5 k_17 k_21 k_22 k_23)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (5 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (ConcreteBinOpErr ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) (rt2) 5 (.str " ") (arg3) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 16 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 k_2 k_5 k_17 k_21 k_22 k_23 arg2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hboe_6
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickletools_py_dis_L2423_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_5 k_17 k_21 k_22 k_23 arg2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_6)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (k_6 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (sl13 : Val) (arg2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22at.w22at_Lib_pickletools_py_read_stringnl_L317_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "readline" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "endswith" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [.bytes [10]])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteGetItem ({ rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) }) (call4) (.ref (rt10).heap.size) (sl13)) →
    (4 < f.fast.size) →
    (ConcreteTruthy ({ rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) }) (arg2) false) →
    (ConcreteTruthy ({ rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (sl13) { { rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) } with pyRecursionRemaining := ({ rt10 with heap := (rt10).heap.push (.slice (.none) (.int (-1)) .none) }).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt5 rt10 k_6 arg0 m2 call4 m7 call9 sl13 arg2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 htr_14 hgi_15 hp_16 htr_17 htr_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt14 := { rt12 with heap := (rt12).heap.push (.slice (.none) (.int (-1)) .none) }
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22at.w22at_Lib_pickletools_py_read_stringnl_L317_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt16 rt18 k_6 arg0 m2 .null call4 m7 .null call9 sl13 arg2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_15) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard166_bridge_count : Nat := 75
def shard166_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard166_bridge_thm : shard166_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-166"
    pyFile := "Lib/pdb.py"
    pyFns := ["libBridgesExt_shard_166"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (51 ok, 24 err; 24 pure, 51 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt166.lean"
    status := .proven
    prop := ``shard166_bridge_spec
    thm := some ``shard166_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt166
